import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_card.dart';
import '../../domain/entities/scanned_receipt.dart';
import 'category_chip_list.dart';
import 'confidence_indicator.dart';
import 'extracted_field_card.dart';
import 'line_items_expansion.dart';
import 'receipt_thumbnail_card.dart';

class ReviewFormFields extends StatelessWidget {
  const ReviewFormFields({
    super.key,
    required this.receipt,
    required this.category,
    required this.date,
    required this.currencySymbol,
    required this.merchantController,
    required this.amountController,
    required this.onCategorySelected,
    required this.onDateTap,
  });

  final ScannedReceipt receipt;
  final String category;
  final DateTime date;
  final String currencySymbol;
  final TextEditingController merchantController;
  final TextEditingController amountController;
  final ValueChanged<String> onCategorySelected;
  final VoidCallback onDateTap;

  InputDecoration _underlineDecoration({String? prefixText}) {
    return InputDecoration(
      isDense: true,
      filled: false,
      contentPadding: EdgeInsets.zero,
      prefixText: prefixText,
      border: const UnderlineInputBorder(),
      enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.divider)),
      focusedBorder:
          const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.primary, width: 2)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ReceiptThumbnailCard(imageFile: receipt.imageFile, confidence: receipt.confidence),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
          child: Text('Extracted Information', style: textTheme.titleMedium),
        ),
        ExtractedFieldCard(
          icon: Icons.store_rounded,
          iconColor: AppColors.primary,
          label: 'Merchant Name',
          child: TextFormField(
            controller: merchantController,
            style: textTheme.titleMedium,
            decoration: _underlineDecoration(),
            validator: (value) =>
                (value == null || value.trim().length < 2) ? 'Enter at least 2 characters' : null,
          ),
        ),
        ExtractedFieldCard(
          icon: Icons.payments_rounded,
          iconColor: AppColors.success,
          label: 'Amount',
          child: TextFormField(
            controller: amountController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            decoration: _underlineDecoration(prefixText: currencySymbol),
            validator: (value) {
              final amount = double.tryParse(value?.trim() ?? '');
              return (amount == null || amount <= 0) ? 'Enter a valid amount' : null;
            },
          ),
        ),
        if (receipt.items.isNotEmpty)
          AppCard(
            margin: const EdgeInsets.only(bottom: AppSpacing.md),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: LineItemsExpansion(items: receipt.items, currencySymbol: currencySymbol),
            ),
          ),
        ExtractedFieldCard(
          icon: Icons.calendar_today_rounded,
          iconColor: AppColors.primary,
          label: 'Date',
          child: TextFormField(
            key: ValueKey(date),
            initialValue: DateFormat('EEE, d MMM yyyy').format(date),
            readOnly: true,
            style: textTheme.titleMedium,
            decoration: _underlineDecoration(),
            onTap: onDateTap,
          ),
        ),
        ExtractedFieldCard(
          icon: Icons.label_rounded,
          iconColor: AppColors.categoryColor(category),
          label: 'Category',
          child: CategoryChipList(selected: category, onSelected: onCategorySelected),
        ),
        const SizedBox(height: AppSpacing.sm),
        ConfidenceIndicator(confidence: receipt.confidence),
      ],
    );
  }
}
