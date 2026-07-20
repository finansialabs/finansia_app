import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/presentation/widgets/app_back_button.dart';
import '../../../../shared/presentation/widgets/app_date_picker.dart';
import '../../../../shared/presentation/widgets/app_glass_surface.dart';
import '../../../../shared/presentation/widgets/app_segmented_control.dart';
import '../../../../shared/utils/currency_formatter.dart';

class AnalyticsPage extends StatefulWidget {
  const AnalyticsPage({super.key});

  static const double _income = 12750000;
  static const double _expense = 8450000;

  static const List<_ChartPoint> _trendData = [
    _ChartPoint('Jan', 5.8, AppColors.primary),
    _ChartPoint('Feb', 7.2, AppColors.primary),
    _ChartPoint('Mar', 6.6, AppColors.primary),
    _ChartPoint('Apr', 9.4, AppColors.primary),
    _ChartPoint('Mei', 8.1, AppColors.primary),
    _ChartPoint('Jun', 10.6, AppColors.primary),
  ];

  static const List<_CategoryBreakdown> _expenseCategories = [
    _CategoryBreakdown('Makanan', 32, AppColors.error),
    _CategoryBreakdown('Transport', 24, AppColors.info),
    _CategoryBreakdown('Belanja', 18, AppColors.warning),
    _CategoryBreakdown('Lainnya', 26, AppColors.teal),
  ];

  static const List<_CategoryBreakdown> _incomeSources = [
    _CategoryBreakdown('Gaji Utama', 72, AppColors.primary),
    _CategoryBreakdown('Freelance', 18, AppColors.info),
    _CategoryBreakdown('Bonus', 10, AppColors.warning),
  ];

  @override
  State<AnalyticsPage> createState() => _AnalyticsPageState();
}

class _AnalyticsPageState extends State<AnalyticsPage> {
  _AnalyticsPeriod _selectedPeriod = _AnalyticsPeriod.month;
  DateTimeRange? _selectedDateRange;

  void _handleExportSelected(_ExportFormat format) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Export ${format == _ExportFormat.pdf ? '.pdf' : '.xls'} akan disiapkan.',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _selectDateRange() async {
    final range = await showAppDateRangePicker(
      context: context,
      initialDateRange: _selectedDateRange,
    );

    if (!mounted || range == null) {
      return;
    }

    setState(() {
      _selectedDateRange = range;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.transparent,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: const AppBackButton(light: true),
        title: const Text(
          'Laporan',
          style: TextStyle(
            color: AppColors.glassWhite,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          _ExportMenuButton(onSelected: _handleExportSelected),
          const SizedBox(width: 12),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 112),
        children: [
          _AnalyticsFilterBar(
            selectedPeriod: _selectedPeriod,
            hasCustomDateRange: _selectedDateRange != null,
            onPeriodChanged: (period) {
              setState(() {
                _selectedPeriod = period;
                _selectedDateRange = null;
              });
            },
            onDateRangeTap: _selectDateRange,
          ),
          const SizedBox(height: 18),
          const Row(
            children: [
              Expanded(
                child: _SummaryCard(
                  title: 'Pemasukan',
                  value: AnalyticsPage._income,
                  icon: Icons.arrow_downward_rounded,
                  color: AppColors.success,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _SummaryCard(
                  title: 'Pengeluaran',
                  value: AnalyticsPage._expense,
                  icon: Icons.arrow_upward_rounded,
                  color: AppColors.error,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const _NetCashflowCard(
            income: AnalyticsPage._income,
            expense: AnalyticsPage._expense,
          ),
          const SizedBox(height: 16),
          const _SectionCard(
            title: 'Tren Keuangan',
            child: _SimpleBarChart(points: AnalyticsPage._trendData),
          ),
          const SizedBox(height: 16),
          const _SectionCard(
            title: 'Kategori Pengeluaran',
            child: _BreakdownList(items: AnalyticsPage._expenseCategories),
          ),
          const SizedBox(height: 16),
          const _SectionCard(
            title: 'Sumber Pemasukan',
            child: _BreakdownList(items: AnalyticsPage._incomeSources),
          ),
        ],
      ),
    );
  }
}

enum _AnalyticsPeriod {
  month('Bulan Ini'),
  quarter('3 Bulan'),
  all('Semua');

  const _AnalyticsPeriod(this.label);
  final String label;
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
      child: AppGlassSurface(
        level: AppGlassLevel.chrome,
        height: 38,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        radius: 14,
        blur: 12,
        color: AppColors.glassWhite.withValues(alpha: 0.70),
        borderColor: AppColors.glassWhite.withValues(alpha: 0.70),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.file_upload_outlined,
              color: AppColors.neutral800,
              size: 19,
            ),
            SizedBox(width: 6),
            Text(
              'Export',
              style: TextStyle(
                color: AppColors.neutral800,
                fontSize: 12,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
      itemBuilder: (context) => const [
        PopupMenuItem(
          value: _ExportFormat.pdf,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.picture_as_pdf_outlined,
                  color: AppColors.neutral700, size: 20),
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
              Icon(Icons.grid_on_rounded,
                  color: AppColors.neutral700, size: 20),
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
    required this.hasCustomDateRange,
    required this.onPeriodChanged,
    required this.onDateRangeTap,
  });

  final _AnalyticsPeriod selectedPeriod;
  final bool hasCustomDateRange;
  final ValueChanged<_AnalyticsPeriod> onPeriodChanged;
  final VoidCallback onDateRangeTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _PeriodFilter(
            selectedPeriod: selectedPeriod,
            onChanged: onPeriodChanged,
          ),
        ),
        const SizedBox(width: 10),
        _DateRangeFilterButton(
          isActive: hasCustomDateRange,
          onTap: onDateRangeTap,
        ),
      ],
    );
  }
}

class _PeriodFilter extends StatelessWidget {
  const _PeriodFilter({
    required this.selectedPeriod,
    required this.onChanged,
  });

  final _AnalyticsPeriod selectedPeriod;
  final ValueChanged<_AnalyticsPeriod> onChanged;

  @override
  Widget build(BuildContext context) {
    return AppSegmentedControl<_AnalyticsPeriod>(
      selectedValue: selectedPeriod,
      onChanged: onChanged,
      items: _AnalyticsPeriod.values
          .map(
            (period) => AppSegmentedControlItem<_AnalyticsPeriod>(
              value: period,
              label: period.label,
            ),
          )
          .toList(),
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
          color: AppColors.glassWhite.withValues(alpha: 0.70),
          borderColor: isActive
              ? AppColors.primary.withValues(alpha: 0.70)
              : AppColors.glassWhite.withValues(alpha: 0.70),
          borderWidth: isActive ? 1.5 : 1,
          child: Icon(
            Icons.tune_rounded,
            color: isActive ? AppColors.primary : AppColors.neutral700,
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
  });

  final String title;
  final double value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.neutral200),
        boxShadow: [
          BoxShadow(
            color: AppColors.neutral900.withValues(alpha: 0.06),
            blurRadius: 14,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 14),
          Text(
            title,
            style: const TextStyle(
              color: AppColors.neutral500,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              CurrencyFormatter.rupiah(value),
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

class _NetCashflowCard extends StatelessWidget {
  const _NetCashflowCard({
    required this.income,
    required this.expense,
  });

  final double income;
  final double expense;

  @override
  Widget build(BuildContext context) {
    final double net = income - expense;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primaryDark.withValues(alpha: 0.96),
            AppColors.primary.withValues(alpha: 0.86),
          ],
        ),
        border: Border.all(color: AppColors.glassWhite.withValues(alpha: 0.22)),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryDark.withValues(alpha: 0.18),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppColors.glassWhite.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.savings_rounded,
                color: AppColors.glassWhite, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Selisih Bulan Ini',
                  style: TextStyle(
                    color: AppColors.glassWhite70,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  CurrencyFormatter.rupiah(net),
                  style: const TextStyle(
                    color: AppColors.glassWhite,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.trending_up_rounded,
              color: AppColors.primaryLight, size: 28),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.child,
  });

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.neutral200),
        boxShadow: [
          BoxShadow(
            color: AppColors.neutral900.withValues(alpha: 0.06),
            blurRadius: 14,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: AppColors.neutral900,
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 18),
          child,
        ],
      ),
    );
  }
}

class _SimpleBarChart extends StatelessWidget {
  const _SimpleBarChart({required this.points});

  final List<_ChartPoint> points;

  @override
  Widget build(BuildContext context) {
    final double maxValue = points
        .map((point) => point.value)
        .reduce((value, element) => value > element ? value : element);

    return SizedBox(
      height: 150,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: points.map((point) {
          final double barHeight = 96 * (point.value / maxValue);

          return Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  width: 18,
                  height: barHeight,
                  decoration: BoxDecoration(
                    color: point.color,
                    borderRadius: BorderRadius.circular(9),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  point.label,
                  style: const TextStyle(
                    color: AppColors.neutral500,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _BreakdownList extends StatelessWidget {
  const _BreakdownList({required this.items});

  final List<_CategoryBreakdown> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: items.map((item) => _BreakdownRow(item: item)).toList(),
    );
  }
}

class _BreakdownRow extends StatelessWidget {
  const _BreakdownRow({required this.item});

  final _CategoryBreakdown item;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: item.color,
              shape: BoxShape.circle,
            ),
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
      ),
    );
  }
}

class _ChartPoint {
  const _ChartPoint(this.label, this.value, this.color);

  final String label;
  final double value;
  final Color color;
}

class _CategoryBreakdown {
  const _CategoryBreakdown(this.label, this.percent, this.color);

  final String label;
  final double percent;
  final Color color;
}
