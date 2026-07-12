import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';
import '../../domain/entities/receipt_item.dart';

class LineItemsExpansion extends StatelessWidget {
  const LineItemsExpansion({
    super.key,
    required this.items,
    required this.currencySymbol,
  });

  final List<ReceiptItem> items;
  final String currencySymbol;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        tilePadding: EdgeInsets.zero,
        childrenPadding: const EdgeInsets.only(bottom: AppSpacing.sm),
        title: Text('Line items (${items.length})', style: textTheme.bodyMedium),
        children: [
          for (final item in items)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
              child: Row(
                children: [
                  Expanded(child: Text(item.name, style: textTheme.bodyMedium)),
                  Text(
                    '$currencySymbol${item.amount.toStringAsFixed(2)}',
                    style: textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
