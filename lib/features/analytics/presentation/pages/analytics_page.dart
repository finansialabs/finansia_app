import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/presentation/widgets/app_back_button.dart';
import '../../../../shared/presentation/widgets/app_balance_hero_card.dart';
import '../../../../shared/presentation/widgets/app_date_picker.dart';
import '../../../../shared/presentation/widgets/app_glass_icon_button.dart';
import '../../../../shared/presentation/widgets/app_glass_surface.dart';
import '../../../../shared/presentation/widgets/app_main_page_header.dart';
import '../../../../shared/presentation/widgets/app_segmented_control.dart';
import '../../../../shared/utils/currency_formatter.dart';
import '../../../../shared/utils/date_formatter.dart';
import '../../../../shared/utils/sensitive_value_masker.dart';

class AnalyticsPage extends StatefulWidget {
  const AnalyticsPage({this.showBackButton = true, super.key});

  final bool showBackButton;

  @override
  State<AnalyticsPage> createState() => _AnalyticsPageState();
}

class _AnalyticsPageState extends State<AnalyticsPage> {
  _AnalyticsPeriod? _selectedPeriod = _AnalyticsPeriod.month;
  DateTimeRange? _selectedDateRange;
  bool _isAmountVisible = true;

  _AnalyticsSnapshot get _snapshot {
    final dateRange = _selectedDateRange;
    if (dateRange != null) {
      return _customSnapshot(dateRange);
    }

    switch (_selectedPeriod ?? _AnalyticsPeriod.month) {
      case _AnalyticsPeriod.month:
        return _monthSnapshot;
      case _AnalyticsPeriod.quarter:
        return _quarterSnapshot;
      case _AnalyticsPeriod.all:
        return _allSnapshot;
    }
  }

  String get _activePeriodLabel {
    final dateRange = _selectedDateRange;
    if (dateRange != null) {
      return DateFormatter.dateRange(dateRange.start, dateRange.end);
    }
    return (_selectedPeriod ?? _AnalyticsPeriod.month).summaryLabel;
  }

  void _handleExportSelected(_ExportFormat format) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Laporan $_activePeriodLabel dalam format '
          '${format == _ExportFormat.pdf ? '.pdf' : '.xls'} akan disiapkan.',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _selectDateRange() async {
    final range = await showAppDateRangePicker(
      context: context,
      initialDateRange: _selectedDateRange,
      lastDate: DateTime.now(),
    );

    if (!mounted || range == null) return;

    setState(() {
      _selectedDateRange = range;
      _selectedPeriod = null;
    });
  }

  void _selectPeriod(_AnalyticsPeriod period) {
    setState(() {
      _selectedPeriod = period;
      _selectedDateRange = null;
    });
  }

  void _clearCustomRange() {
    setState(() {
      _selectedPeriod = _AnalyticsPeriod.month;
      _selectedDateRange = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final snapshot = _snapshot;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: AppColors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: AppColors.transparent,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              AppMainPageHeader(
                title: 'Laporan',
                leading: widget.showBackButton
                    ? const AppBackButton(light: true)
                    : null,
                action: _ExportMenuButton(
                  onSelected: _handleExportSelected,
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 112),
                  children: [
                    _AnalyticsFilterBar(
                      selectedPeriod: _selectedPeriod,
                      selectedDateRange: _selectedDateRange,
                      onPeriodChanged: _selectPeriod,
                      onDateRangeTap: _selectDateRange,
                      onClearDateRange: _clearCustomRange,
                    ),
                    const SizedBox(height: 18),
                    AppBalanceHeroCard(
                      label: 'Selisih $_activePeriodLabel',
                      amount: CurrencyFormatter.rupiah(
                        snapshot.netCashflow.abs(),
                      ),
                      isAmountVisible: _isAmountVisible,
                      onVisibilityToggle: () {
                        setState(
                          () => _isAmountVisible = !_isAmountVisible,
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _SummaryCard(
                            title: 'Pemasukan',
                            value: snapshot.income,
                            icon: Icons.arrow_downward_rounded,
                            color: AppColors.success,
                            isAmountVisible: _isAmountVisible,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _SummaryCard(
                            title: 'Pengeluaran',
                            value: snapshot.expense,
                            icon: Icons.arrow_upward_rounded,
                            color: AppColors.error,
                            isAmountVisible: _isAmountVisible,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _SectionCard(
                      title: 'Tren Keuangan',
                      subtitle: _activePeriodLabel,
                      child: _FinancialTrendChart(
                        points: snapshot.trendData,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _SectionCard(
                      title: 'Kategori Pengeluaran',
                      subtitle: _activePeriodLabel,
                      child: _ExpenseCategoryChart(
                        items: snapshot.expenseCategories,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _SectionCard(
                      title: 'Sumber Pemasukan',
                      subtitle: _activePeriodLabel,
                      child: _BreakdownList(
                        items: snapshot.incomeSources,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum _AnalyticsPeriod {
  month('Bulan Ini', 'Bulan Ini'),
  quarter('3 Bulan', '3 Bulan Terakhir'),
  all('Semua', 'Semua Periode');

  const _AnalyticsPeriod(this.label, this.summaryLabel);

  final String label;
  final String summaryLabel;
}

enum _ExportFormat { pdf, xls }

class _ExportMenuButton extends StatelessWidget {
  const _ExportMenuButton({required this.onSelected});

  final ValueChanged<_ExportFormat> onSelected;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<_ExportFormat>(
      tooltip: 'Export laporan',
      onSelected: onSelected,
      position: PopupMenuPosition.under,
      child: const IgnorePointer(
        child: AppGlassIconButton(
          tooltip: 'Export laporan',
          icon: Icons.file_upload_outlined,
        ),
      ),
      itemBuilder: (context) => const [
        PopupMenuItem(
          value: _ExportFormat.pdf,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.picture_as_pdf_outlined,
                color: AppColors.neutral700,
                size: 20,
              ),
              SizedBox(width: 10),
              Text('Export .pdf'),
            ],
          ),
        ),
        PopupMenuItem(
          value: _ExportFormat.xls,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.grid_on_rounded,
                color: AppColors.neutral700,
                size: 20,
              ),
              SizedBox(width: 10),
              Text('Export .xls'),
            ],
          ),
        ),
      ],
    );
  }
}

class _AnalyticsFilterBar extends StatelessWidget {
  const _AnalyticsFilterBar({
    required this.selectedPeriod,
    required this.selectedDateRange,
    required this.onPeriodChanged,
    required this.onDateRangeTap,
    required this.onClearDateRange,
  });

  final _AnalyticsPeriod? selectedPeriod;
  final DateTimeRange? selectedDateRange;
  final ValueChanged<_AnalyticsPeriod> onPeriodChanged;
  final VoidCallback onDateRangeTap;
  final VoidCallback onClearDateRange;

  @override
  Widget build(BuildContext context) {
    final dateRange = selectedDateRange;

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: AppSegmentedControl<_AnalyticsPeriod>(
                selectedValue: selectedPeriod,
                onChanged: onPeriodChanged,
                items: _AnalyticsPeriod.values
                    .map(
                      (period) => AppSegmentedControlItem<_AnalyticsPeriod>(
                        value: period,
                        label: period.label,
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(width: 10),
            _DateRangeFilterButton(
              isActive: dateRange != null,
              onTap: onDateRangeTap,
            ),
          ],
        ),
        if (dateRange != null) ...[
          const SizedBox(height: 10),
          AppGlassSurface(
            level: AppGlassLevel.subtle,
            height: 40,
            radius: 14,
            blur: 10,
            color: AppColors.glassWhite.withValues(alpha: 0.42),
            borderColor: AppColors.glassWhite.withValues(alpha: 0.52),
            padding: const EdgeInsets.only(left: 12, right: 4),
            child: Row(
              children: [
                const Icon(
                  Icons.date_range_rounded,
                  color: AppColors.glassWhite,
                  size: 18,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    DateFormatter.dateRange(dateRange.start, dateRange.end),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.glassWhite,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'Hapus filter tanggal',
                  onPressed: onClearDateRange,
                  visualDensity: VisualDensity.compact,
                  icon: const Icon(
                    Icons.close_rounded,
                    color: AppColors.glassWhite,
                    size: 18,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _DateRangeFilterButton extends StatelessWidget {
  const _DateRangeFilterButton({
    required this.isActive,
    required this.onTap,
  });

  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: 'Filter tanggal',
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: AppGlassSurface(
          level: AppGlassLevel.chrome,
          width: 48,
          height: 44,
          radius: 16,
          blur: 12,
          color: AppColors.glassWhite.withValues(
            alpha: isActive ? 0.38 : 0.24,
          ),
          borderColor: AppColors.glassWhite.withValues(
            alpha: isActive ? 0.58 : 0.28,
          ),
          borderWidth: isActive ? 1.5 : 1,
          child: const Icon(
            Icons.tune_rounded,
            color: AppColors.glassWhite,
            size: 21,
          ),
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    required this.isAmountVisible,
  });

  final String title;
  final double value;
  final IconData icon;
  final Color color;
  final bool isAmountVisible;

  @override
  Widget build(BuildContext context) {
    final formattedValue = CurrencyFormatter.rupiah(value);
    final displayedValue = isAmountVisible
        ? formattedValue
        : SensitiveValueMasker.compactDigits(formattedValue);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.neutral200),
        boxShadow: [
          BoxShadow(
            color: AppColors.neutral900.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 19),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.neutral600,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              displayedValue,
              maxLines: 1,
              style: const TextStyle(
                color: AppColors.neutral900,
                fontSize: 17,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.subtitle,
    required this.child,
  });

  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.neutral200),
        boxShadow: [
          BoxShadow(
            color: AppColors.neutral900.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.neutral900,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Flexible(
                child: Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    color: AppColors.neutral500,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          child,
        ],
      ),
    );
  }
}

class _FinancialTrendChart extends StatelessWidget {
  const _FinancialTrendChart({required this.points});

  final List<_TrendPoint> points;

  @override
  Widget build(BuildContext context) {
    final highestValue = points.fold<double>(0, (highest, point) {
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
                      if (index < 0 || index >= points.length) {
                        return const SizedBox.shrink();
                      }
                      return Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(
                          points[index].label,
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
              barGroups: List.generate(points.length, (index) {
                final point = points[index];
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

class _ExpenseCategoryChart extends StatelessWidget {
  const _ExpenseCategoryChart({required this.items});

  final List<_CategoryBreakdown> items;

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
                  sections: items
                      .map(
                        (item) => PieChartSectionData(
                          value: item.percent,
                          color: item.color,
                          radius: chartSize * 0.24,
                          showTitle: false,
                        ),
                      )
                      .toList(),
                ),
                swapAnimationDuration: const Duration(milliseconds: 280),
                swapAnimationCurve: Curves.easeOutCubic,
              ),
            ),
            const SizedBox(width: 18),
            Expanded(child: _CompactCategoryLegend(items: items)),
          ],
        );
      },
    );
  }
}

class _CompactCategoryLegend extends StatelessWidget {
  const _CompactCategoryLegend({required this.items});

  final List<_CategoryBreakdown> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: items.map((item) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: Row(
            children: [
              Container(
                width: 9,
                height: 9,
                decoration: BoxDecoration(
                  color: item.color,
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
                '${item.percent.toStringAsFixed(0)}%',
                style: const TextStyle(
                  color: AppColors.neutral500,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class _BreakdownList extends StatelessWidget {
  const _BreakdownList({required this.items});

  final List<_CategoryBreakdown> items;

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

class _BreakdownRow extends StatelessWidget {
  const _BreakdownRow({required this.item});

  final _CategoryBreakdown item;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: item.color, shape: BoxShape.circle),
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
                    '${item.percent.toStringAsFixed(0)}%',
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
                  value: item.percent / 100,
                  minHeight: 7,
                  backgroundColor: AppColors.neutral100,
                  valueColor: AlwaysStoppedAnimation<Color>(item.color),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _AnalyticsSnapshot {
  const _AnalyticsSnapshot({
    required this.income,
    required this.expense,
    required this.trendData,
    required this.expenseCategories,
    required this.incomeSources,
  });

  final double income;
  final double expense;
  final List<_TrendPoint> trendData;
  final List<_CategoryBreakdown> expenseCategories;
  final List<_CategoryBreakdown> incomeSources;

  double get netCashflow => income - expense;
}

class _TrendPoint {
  const _TrendPoint(this.label, this.income, this.expense);

  final String label;
  final double income;
  final double expense;
}

class _CategoryBreakdown {
  const _CategoryBreakdown(this.label, this.percent, this.color);

  final String label;
  final double percent;
  final Color color;
}

const _AnalyticsSnapshot _monthSnapshot = _AnalyticsSnapshot(
  income: 12750000,
  expense: 8450000,
  trendData: [
    _TrendPoint('M1', 1.8, 1.9),
    _TrendPoint('M2', 2.2, 2.1),
    _TrendPoint('M3', 1.5, 2.3),
    _TrendPoint('M4', 7.25, 2.15),
  ],
  expenseCategories: [
    _CategoryBreakdown('Makanan', 32, AppColors.error),
    _CategoryBreakdown('Transport', 24, AppColors.info),
    _CategoryBreakdown('Belanja', 18, AppColors.warning),
    _CategoryBreakdown('Lainnya', 26, AppColors.teal),
  ],
  incomeSources: [
    _CategoryBreakdown('Gaji Utama', 72, AppColors.primary),
    _CategoryBreakdown('Freelance', 18, AppColors.info),
    _CategoryBreakdown('Bonus', 10, AppColors.warning),
  ],
);

const _AnalyticsSnapshot _quarterSnapshot = _AnalyticsSnapshot(
  income: 38200000,
  expense: 25900000,
  trendData: [
    _TrendPoint('Mei', 12.1, 8.2),
    _TrendPoint('Jun', 13.35, 9.1),
    _TrendPoint('Jul', 12.75, 8.6),
  ],
  expenseCategories: [
    _CategoryBreakdown('Makanan', 29, AppColors.error),
    _CategoryBreakdown('Transport', 21, AppColors.info),
    _CategoryBreakdown('Belanja', 27, AppColors.warning),
    _CategoryBreakdown('Lainnya', 23, AppColors.teal),
  ],
  incomeSources: [
    _CategoryBreakdown('Gaji Utama', 68, AppColors.primary),
    _CategoryBreakdown('Freelance', 24, AppColors.info),
    _CategoryBreakdown('Bonus', 8, AppColors.warning),
  ],
);

const _AnalyticsSnapshot _allSnapshot = _AnalyticsSnapshot(
  income: 142500000,
  expense: 98200000,
  trendData: [
    _TrendPoint('Feb', 18.2, 13.8),
    _TrendPoint('Mar', 21.4, 15.6),
    _TrendPoint('Apr', 20.8, 14.9),
    _TrendPoint('Mei', 25.1, 17.4),
    _TrendPoint('Jun', 27.6, 18.2),
    _TrendPoint('Jul', 29.4, 18.3),
  ],
  expenseCategories: [
    _CategoryBreakdown('Makanan', 27, AppColors.error),
    _CategoryBreakdown('Transport', 22, AppColors.info),
    _CategoryBreakdown('Belanja', 25, AppColors.warning),
    _CategoryBreakdown('Lainnya', 26, AppColors.teal),
  ],
  incomeSources: [
    _CategoryBreakdown('Gaji Utama', 64, AppColors.primary),
    _CategoryBreakdown('Freelance', 23, AppColors.info),
    _CategoryBreakdown('Bonus', 13, AppColors.warning),
  ],
);

_AnalyticsSnapshot _customSnapshot(DateTimeRange range) {
  final dayCount = range.duration.inDays + 1;
  final scale = (dayCount / 30).clamp(0.2, 12.0);
  final income = 12750000 * scale;
  final expense = 8450000 * scale;
  final duration = range.duration;

  String pointLabel(double fraction) {
    final date = range.start.add(
      Duration(seconds: (duration.inSeconds * fraction).round()),
    );
    return '${date.day}/${date.month}';
  }

  return _AnalyticsSnapshot(
    income: income,
    expense: expense,
    trendData: [
      _TrendPoint(
          pointLabel(0), income * 0.18 / 1000000, expense * 0.24 / 1000000),
      _TrendPoint(
          pointLabel(0.33), income * 0.22 / 1000000, expense * 0.21 / 1000000),
      _TrendPoint(
          pointLabel(0.66), income * 0.27 / 1000000, expense * 0.25 / 1000000),
      _TrendPoint(
          pointLabel(1), income * 0.33 / 1000000, expense * 0.30 / 1000000),
    ],
    expenseCategories: const [
      _CategoryBreakdown('Makanan', 31, AppColors.error),
      _CategoryBreakdown('Transport', 23, AppColors.info),
      _CategoryBreakdown('Belanja', 20, AppColors.warning),
      _CategoryBreakdown('Lainnya', 26, AppColors.teal),
    ],
    incomeSources: const [
      _CategoryBreakdown('Gaji Utama', 70, AppColors.primary),
      _CategoryBreakdown('Freelance', 20, AppColors.info),
      _CategoryBreakdown('Bonus', 10, AppColors.warning),
    ],
  );
}
