import 'dart:io';
import '../../domain/entities/receipt_item.dart';
import '../../domain/entities/scanned_receipt.dart';

class ReceiptItemModel extends ReceiptItem {
  const ReceiptItemModel({required super.name, required super.amount});

  factory ReceiptItemModel.fromJson(Map<String, dynamic> json) {
    return ReceiptItemModel(
      name: json['name'] as String? ?? 'Unknown item',
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
    );
  }
}

class ScannedReceiptModel extends ScannedReceipt {
  const ScannedReceiptModel({
    required super.merchantName,
    required super.totalAmount,
    required super.currency,
    required super.date,
    required super.category,
    required super.items,
    required super.confidence,
    required super.imageFile,
  });

  factory ScannedReceiptModel.fromJson(
    Map<String, dynamic> json, {
    required File imageFile,
  }) {
    final itemsJson = json['items'] as List<dynamic>? ?? const [];
    return ScannedReceiptModel(
      merchantName: json['merchant_name'] as String?,
      totalAmount: (json['total_amount'] as num?)?.toDouble(),
      currency: json['currency'] as String? ?? 'INR',
      date: DateTime.tryParse(json['date'] as String? ?? ''),
      category: json['category'] as String?,
      items: itemsJson
          .map((item) => ReceiptItemModel.fromJson(item as Map<String, dynamic>))
          .toList(),
      confidence: (json['confidence'] as num?)?.toDouble() ?? 0.0,
      imageFile: imageFile,
    );
  }
}
