import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/constants/gemini_constants.dart';
import '../../../../core/errors/scanner_exceptions.dart';
import '../../domain/entities/scanned_receipt.dart';
import '../models/scanned_receipt_model.dart';

@injectable
class GeminiDatasource {
  const GeminiDatasource(this._model);

  final GenerativeModel _model;

  static const _requestTimeout = Duration(seconds: 30);

  Future<ScannedReceipt> scanReceipt(File imageFile) async {
    if (GeminiConstants.apiKey.isEmpty) {
      throw const GeminiNotConfiguredException();
    }

    final bytes = await imageFile.readAsBytes();
    final mimeType = imageFile.path.toLowerCase().endsWith('.png')
        ? 'image/png'
        : 'image/jpeg';

    final String text;
    try {
      final response = await _model.generateContent([
        Content.multi([
          TextPart(GeminiConstants.receiptExtractionPrompt),
          DataPart(mimeType, bytes),
        ]),
      ]).timeout(_requestTimeout);
      final responseText = response.text;
      if (responseText == null || responseText.isEmpty) {
        throw const GeminiException();
      }
      text = responseText;
    } on GeminiException {
      rethrow;
    } on TimeoutException {
      throw const GeminiTimeoutException();
    } on InvalidApiKey {
      throw const GeminiNotConfiguredException();
    } on GenerativeAIException catch (e) {
      throw _isRateLimit(e.message) ? const GeminiRateLimitException() : const GeminiException();
    } catch (_) {
      throw const GeminiException();
    }

    final ScannedReceipt receipt;
    try {
      final json = jsonDecode(_stripCodeFences(text)) as Map<String, dynamic>;
      if (json.containsKey('error')) {
        throw const NotAReceiptException();
      }
      receipt = ScannedReceiptModel.fromJson(json, imageFile: imageFile);
    } on NotAReceiptException {
      rethrow;
    } catch (_) {
      throw const ParseException();
    }

    if (receipt.merchantName == null &&
        receipt.totalAmount == null &&
        receipt.date == null &&
        receipt.category == null) {
      throw const ReceiptUnclearException();
    }

    return receipt;
  }

  bool _isRateLimit(String message) {
    final normalized = message.toLowerCase();
    return normalized.contains('429') ||
        normalized.contains('quota') ||
        normalized.contains('rate limit') ||
        normalized.contains('resource_exhausted');
  }

  String _stripCodeFences(String text) {
    final trimmed = text.trim();
    if (!trimmed.startsWith('```')) return trimmed;
    return trimmed
        .replaceAll(RegExp(r'^```[a-zA-Z]*\n?'), '')
        .replaceAll(RegExp(r'```$'), '')
        .trim();
  }
}
