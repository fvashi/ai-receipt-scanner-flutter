import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/currency_utils.dart';
import '../../../../core/widgets/app_card.dart';
import 'category_legend.dart';

class CategorySpendingCard extends StatefulWidget {
  const CategorySpendingCard({super.key, required this.categoryTotals, required this.monthLabel});

  final Map<String, double> categoryTotals;
  final String monthLabel;

  @override
  State<CategorySpendingCard> createState() => _CategorySpendingCardState();
}

class _CategorySpendingCardState extends State<CategorySpendingCard> {
  int? _touchedIndex;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final entries = widget.categoryTotals.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final total = widget.categoryTotals.values.fold<double>(0, (sum, v) => sum + v);

    return AppCard(
      margin: const EdgeInsets.all(AppSpacing.lg),
      bordered: false,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Spending by category', style: textTheme.titleMedium),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: AppSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(AppRadius.chip),
                  ),
                  child: Text(
                    widget.monthLabel,
                    style: textTheme.bodySmall?.copyWith(color: AppColors.primary),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            SizedBox(
              height: 340,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  PieChart(
                    PieChartData(
                      sections: [
                        for (var i = 0; i < entries.length; i++)
                          PieChartSectionData(
                            value: entries[i].value,
                            color: AppColors.categoryColor(entries[i].key),
                            radius: _touchedIndex == i ? 88 : 80,
                            showTitle: false,
                          ),
                      ],
                      centerSpaceRadius: 80,
                      sectionsSpace: 2,
                      pieTouchData: PieTouchData(
                        touchCallback: (event, response) {
                          setState(() {
                            _touchedIndex = response?.touchedSection?.touchedSectionIndex;
                          });
                        },
                      ),
                    ),
                    duration: const Duration(milliseconds: 600),
                  ),
                  _CenterLabel(entries: entries, touchedIndex: _touchedIndex, total: total),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            CategoryLegend(entries: entries, total: total),
          ],
        ),
      ),
    );
  }
}

class _CenterLabel extends StatelessWidget {
  const _CenterLabel({required this.entries, required this.touchedIndex, required this.total});

  final List<MapEntry<String, double>> entries;
  final int? touchedIndex;
  final double total;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    if (touchedIndex != null && touchedIndex! >= 0 && touchedIndex! < entries.length) {
      final entry = entries[touchedIndex!];
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(entry.key, style: textTheme.titleMedium),
          Text(
            formatAmount(entry.value),
            style: textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
          ),
        ],
      );
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('Total', style: textTheme.bodySmall?.copyWith(color: AppColors.textSecondary)),
        Text(
          formatAmount(total),
          style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
