import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/analytics_report.dart';
import '../analytics_presenter.dart';

class AnalyticsFinancialTrendChart extends StatelessWidget {
  const AnalyticsFinancialTrendChart({required this.points, super.key});

  final List<AnalyticsTrendPoint> points;

  @override
  Widget build(BuildContext context) {
    final valuesInMillions = points
        .map(
          (point) => AnalyticsTrendPoint(
            label: point.label,
            income: point.income / 1000000,
            expense: point.expense / 1000000,
          ),
        )
        .toList(growable: false);
    final highestValue = valuesInMillions.fold<double>(0, (highest, point) {
      final pointMax =
          point.income > point.expense ? point.income : point.expense;
      return pointMax > highest ? pointMax : highest;
    });
    final maxY = highestValue <= 0 ? 1.0 : highestValue * 1.22;

    return Column(
      children: [
        const Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            _ChartLegend(color: AppColors.success, label: 'Pemasukan'),
            SizedBox(width: 14),
            _ChartLegend(color: AppColors.error, label: 'Pengeluaran'),
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 190,
          child: BarChart(
            BarChartData(
              maxY: maxY,
              alignment: BarChartAlignment.spaceAround,
              barTouchData: BarTouchData(enabled: false),
              borderData: FlBorderData(show: false),
              gridData: FlGridData(
                show: true,
                drawVerticalLine: false,
                horizontalInterval: maxY / 2,
                getDrawingHorizontalLine: (value) => const FlLine(
                  color: AppColors.neutral200,
                  strokeWidth: 1,
                ),
              ),
              titlesData: FlTitlesData(
                topTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                rightTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 38,
                    interval: maxY / 2,
                    getTitlesWidget: (value, meta) => Text(
                      '${value.toStringAsFixed(0)} jt',
                      style: const TextStyle(
                        color: AppColors.neutral500,
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 28,
                    getTitlesWidget: (value, meta) {
                      final index = value.toInt();
                      if (index < 0 || index >= valuesInMillions.length) {
                        return const SizedBox.shrink();
                      }
                      return Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(
                          valuesInMillions[index].label,
                          style: const TextStyle(
                            color: AppColors.neutral500,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              barGroups: List.generate(valuesInMillions.length, (index) {
                final point = valuesInMillions[index];
                return BarChartGroupData(
                  x: index,
                  barsSpace: 3,
                  barRods: [
                    _barRod(point.income, AppColors.success),
                    _barRod(point.expense, AppColors.error),
                  ],
                );
              }),
            ),
            swapAnimationDuration: const Duration(milliseconds: 280),
            swapAnimationCurve: Curves.easeOutCubic,
          ),
        ),
      ],
    );
  }

  BarChartRodData _barRod(double value, Color color) {
    return BarChartRodData(
      toY: value,
      width: 9,
      color: color,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(5)),
    );
  }
}

class AnalyticsExpenseCategoryChart extends StatefulWidget {
  const AnalyticsExpenseCategoryChart({
    required this.items,
    required this.onSelected,
    super.key,
  });

  final List<AnalyticsBreakdown> items;
  final ValueChanged<AnalyticsBreakdown> onSelected;

  @override
  State<AnalyticsExpenseCategoryChart> createState() =>
      _AnalyticsExpenseCategoryChartState();
}

class _AnalyticsExpenseCategoryChartState
    extends State<AnalyticsExpenseCategoryChart> {
  int _touchedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final chartSize = constraints.maxWidth < 330 ? 112.0 : 128.0;

        return Row(
          children: [
            SizedBox(
              width: chartSize,
              height: chartSize,
              child: PieChart(
                PieChartData(
                  centerSpaceRadius: chartSize * 0.25,
                  sectionsSpace: 3,
                  startDegreeOffset: -90,
                  pieTouchData: PieTouchData(
                    touchCallback: (event, response) {
                      final section = response?.touchedSection;
                      if (!event.isInterestedForInteractions ||
                          section == null) {
                        setState(() => _touchedIndex = -1);
                        return;
                      }

                      final index = section.touchedSectionIndex;
                      setState(() => _touchedIndex = index);
                      if (event is FlTapUpEvent &&
                          index >= 0 &&
                          index < widget.items.length) {
                        widget.onSelected(widget.items[index]);
                      }
                    },
                  ),
                  sections: List.generate(widget.items.length, (index) {
                    final item = widget.items[index];
                    final isTouched = index == _touchedIndex;
                    return PieChartSectionData(
                      value: item.percentage,
                      color: analyticsBreakdownColor(item.id),
                      radius: chartSize * (isTouched ? 0.28 : 0.24),
                      title: isTouched
                          ? '${item.percentage.toStringAsFixed(0)}%'
                          : '',
                      titleStyle: const TextStyle(
                        color: AppColors.glassWhite,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                      ),
                    );
                  }),
                ),
                swapAnimationDuration: const Duration(milliseconds: 280),
                swapAnimationCurve: Curves.easeOutCubic,
              ),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: _CompactCategoryLegend(
                items: widget.items,
                onSelected: widget.onSelected,
              ),
            ),
          ],
        );
      },
    );
  }
}

class AnalyticsBreakdownList extends StatelessWidget {
  const AnalyticsBreakdownList({required this.items, super.key});

  final List<AnalyticsBreakdown> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(items.length, (index) {
        return Padding(
          padding: EdgeInsets.only(bottom: index == items.length - 1 ? 0 : 14),
          child: _BreakdownRow(item: items[index]),
        );
      }),
    );
  }
}

class _ChartLegend extends StatelessWidget {
  const _ChartLegend({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: const TextStyle(
            color: AppColors.neutral600,
            fontSize: 10,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _CompactCategoryLegend extends StatelessWidget {
  const _CompactCategoryLegend({
    required this.items,
    required this.onSelected,
  });

  final List<AnalyticsBreakdown> items;
  final ValueChanged<AnalyticsBreakdown> onSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: items.map((item) {
        return InkWell(
          onTap: () => onSelected(item),
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Row(
              children: [
                Container(
                  width: 9,
                  height: 9,
                  decoration: BoxDecoration(
                    color: analyticsBreakdownColor(item.id),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    item.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.neutral700,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Text(
                  '${item.percentage.toStringAsFixed(0)}%',
                  style: const TextStyle(
                    color: AppColors.neutral500,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _BreakdownRow extends StatelessWidget {
  const _BreakdownRow({required this.item});

  final AnalyticsBreakdown item;

  @override
  Widget build(BuildContext context) {
    final color = analyticsBreakdownColor(item.id);
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      item.label,
                      style: const TextStyle(
                        color: AppColors.neutral800,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Text(
                    '${item.percentage.toStringAsFixed(0)}%',
                    style: const TextStyle(
                      color: AppColors.neutral500,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 7),
              ClipRRect(
                borderRadius: BorderRadius.circular(99),
                child: LinearProgressIndicator(
                  value: item.percentage / 100,
                  minHeight: 7,
                  backgroundColor: AppColors.neutral100,
                  valueColor: AlwaysStoppedAnimation<Color>(color),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
