import 'dart:io';
import 'package:equatable/equatable.dart';
import 'receipt_item.dart';

class ScannedReceipt extends Equatable {
  const ScannedReceipt({
    required this.merchantName,
    required this.totalAmount,
    required this.currency,
    required this.date,
    required this.category,
    required this.items,
    required this.confidence,
    required this.imageFile,
  });

  final String? merchantName;
  final double? totalAmount;
  final String currency;
  final DateTime? date;
  final String? category;
  final List<ReceiptItem> items;
  final double confidence;
  final File imageFile;

  @override
  List<Object?> get props => [
        merchantName,
        totalAmount,
        currency,
        date,
        category,
        items,
        confidence,
        imageFile.path,
      ];
}
