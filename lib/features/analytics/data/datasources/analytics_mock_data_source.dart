import '../../domain/entities/analytics_filter.dart';
import '../models/analytics_report_model.dart';
import 'analytics_data_source.dart';

class AnalyticsMockDataSource implements AnalyticsDataSource {
  const AnalyticsMockDataSource();

  @override
  Future<AnalyticsReportModel> getReport(AnalyticsFilter filter) async {
    await Future<void>.delayed(const Duration(milliseconds: 350));

    switch (filter.period) {
      case AnalyticsPeriod.month:
        return _monthReport;
      case AnalyticsPeriod.quarter:
        return _quarterReport;
      case AnalyticsPeriod.all:
        return _allReport;
      case AnalyticsPeriod.custom:
        return _customReport(filter);
    }
  }
}

const _monthReport = AnalyticsReportModel(
  income: 12750000,
  expense: 8450000,
  trend: [
    AnalyticsTrendPointModel(label: 'M1', income: 1800000, expense: 1900000),
    AnalyticsTrendPointModel(label: 'M2', income: 2200000, expense: 2100000),
    AnalyticsTrendPointModel(label: 'M3', income: 1500000, expense: 2300000),
    AnalyticsTrendPointModel(label: 'M4', income: 7250000, expense: 2150000),
  ],
  expenseCategories: [
    AnalyticsBreakdownModel(
      id: 'food',
      label: 'Makanan',
      percentage: 32,
      amount: 2704000,
    ),
    AnalyticsBreakdownModel(
      id: 'transport',
      label: 'Transportasi',
      percentage: 24,
      amount: 2028000,
    ),
    AnalyticsBreakdownModel(
      id: 'shopping',
      label: 'Belanja',
      percentage: 18,
      amount: 1521000,
    ),
    AnalyticsBreakdownModel(
      id: 'other',
      label: 'Lainnya',
      percentage: 26,
      amount: 2197000,
    ),
  ],
  incomeSources: [
    AnalyticsBreakdownModel(
      id: 'salary',
      label: 'Gaji Utama',
      percentage: 72,
      amount: 9180000,
    ),
    AnalyticsBreakdownModel(
      id: 'freelance',
      label: 'Freelance',
      percentage: 18,
      amount: 2295000,
    ),
    AnalyticsBreakdownModel(
      id: 'bonus',
      label: 'Bonus',
      percentage: 10,
      amount: 1275000,
    ),
  ],
);

const _quarterReport = AnalyticsReportModel(
  income: 38200000,
  expense: 25900000,
  trend: [
    AnalyticsTrendPointModel(label: 'Mei', income: 12100000, expense: 8200000),
    AnalyticsTrendPointModel(label: 'Jun', income: 13350000, expense: 9100000),
    AnalyticsTrendPointModel(label: 'Jul', income: 12750000, expense: 8600000),
  ],
  expenseCategories: [
    AnalyticsBreakdownModel(
      id: 'food',
      label: 'Makanan',
      percentage: 29,
      amount: 7511000,
    ),
    AnalyticsBreakdownModel(
      id: 'transport',
      label: 'Transportasi',
      percentage: 21,
      amount: 5439000,
    ),
    AnalyticsBreakdownModel(
      id: 'shopping',
      label: 'Belanja',
      percentage: 27,
      amount: 6993000,
    ),
    AnalyticsBreakdownModel(
      id: 'other',
      label: 'Lainnya',
      percentage: 23,
      amount: 5957000,
    ),
  ],
  incomeSources: [
    AnalyticsBreakdownModel(
      id: 'salary',
      label: 'Gaji Utama',
      percentage: 68,
      amount: 25976000,
    ),
    AnalyticsBreakdownModel(
      id: 'freelance',
      label: 'Freelance',
      percentage: 24,
      amount: 9168000,
    ),
    AnalyticsBreakdownModel(
      id: 'bonus',
      label: 'Bonus',
      percentage: 8,
      amount: 3056000,
    ),
  ],
);

const _allReport = AnalyticsReportModel(
  income: 142500000,
  expense: 98200000,
  trend: [
    AnalyticsTrendPointModel(label: 'Feb', income: 18200000, expense: 13800000),
    AnalyticsTrendPointModel(label: 'Mar', income: 21400000, expense: 15600000),
    AnalyticsTrendPointModel(label: 'Apr', income: 20800000, expense: 14900000),
    AnalyticsTrendPointModel(label: 'Mei', income: 25100000, expense: 17400000),
    AnalyticsTrendPointModel(label: 'Jun', income: 27600000, expense: 18200000),
    AnalyticsTrendPointModel(label: 'Jul', income: 29400000, expense: 18300000),
  ],
  expenseCategories: [
    AnalyticsBreakdownModel(
      id: 'food',
      label: 'Makanan',
      percentage: 27,
      amount: 26514000,
    ),
    AnalyticsBreakdownModel(
      id: 'transport',
      label: 'Transportasi',
      percentage: 22,
      amount: 21604000,
    ),
    AnalyticsBreakdownModel(
      id: 'shopping',
      label: 'Belanja',
      percentage: 25,
      amount: 24550000,
    ),
    AnalyticsBreakdownModel(
      id: 'other',
      label: 'Lainnya',
      percentage: 26,
      amount: 25532000,
    ),
  ],
  incomeSources: [
    AnalyticsBreakdownModel(
      id: 'salary',
      label: 'Gaji Utama',
      percentage: 64,
      amount: 91200000,
    ),
    AnalyticsBreakdownModel(
      id: 'freelance',
      label: 'Freelance',
      percentage: 23,
      amount: 32775000,
    ),
    AnalyticsBreakdownModel(
      id: 'bonus',
      label: 'Bonus',
      percentage: 13,
      amount: 18525000,
    ),
  ],
);

AnalyticsReportModel _customReport(AnalyticsFilter filter) {
  final start = filter.startDate;
  final end = filter.endDate;
  if (start == null || end == null || end.isBefore(start)) {
    throw StateError('Rentang tanggal laporan tidak valid.');
  }

  final dayCount = end.difference(start).inDays + 1;
  final scale = (dayCount / 30).clamp(0.2, 12.0);
  final income = 12750000 * scale;
  final expense = 8450000 * scale;
  final duration = end.difference(start);

  String pointLabel(double fraction) {
    final date = start.add(
      Duration(seconds: (duration.inSeconds * fraction).round()),
    );
    return '${date.day}/${date.month}';
  }

  return AnalyticsReportModel(
    income: income,
    expense: expense,
    trend: [
      AnalyticsTrendPointModel(
        label: pointLabel(0),
        income: income * 0.18,
        expense: expense * 0.24,
      ),
      AnalyticsTrendPointModel(
        label: pointLabel(0.33),
        income: income * 0.22,
        expense: expense * 0.21,
      ),
      AnalyticsTrendPointModel(
        label: pointLabel(0.66),
        income: income * 0.27,
        expense: expense * 0.25,
      ),
      AnalyticsTrendPointModel(
        label: pointLabel(1),
        income: income * 0.33,
        expense: expense * 0.30,
      ),
    ],
    expenseCategories: _breakdowns(
      expense,
      const [
        ('food', 'Makanan', 31.0),
        ('transport', 'Transportasi', 23.0),
        ('shopping', 'Belanja', 20.0),
        ('other', 'Lainnya', 26.0),
      ],
    ),
    incomeSources: _breakdowns(
      income,
      const [
        ('salary', 'Gaji Utama', 70.0),
        ('freelance', 'Freelance', 20.0),
        ('bonus', 'Bonus', 10.0),
      ],
    ),
  );
}

List<AnalyticsBreakdownModel> _breakdowns(
  double total,
  List<(String, String, double)> values,
) {
  return values
      .map(
        (item) => AnalyticsBreakdownModel(
          id: item.$1,
          label: item.$2,
          percentage: item.$3,
          amount: total * item.$3 / 100,
        ),
      )
      .toList(growable: false);
}
