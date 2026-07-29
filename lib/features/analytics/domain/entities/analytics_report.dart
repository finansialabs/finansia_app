class AnalyticsReport {
  const AnalyticsReport({
    required this.income,
    required this.expense,
    required this.trend,
    required this.expenseCategories,
    required this.incomeSources,
  });

  final double income;
  final double expense;
  final List<AnalyticsTrendPoint> trend;
  final List<AnalyticsBreakdown> expenseCategories;
  final List<AnalyticsBreakdown> incomeSources;

  double get netCashflow => income - expense;

  bool get hasData => income > 0 || expense > 0;
}

class AnalyticsTrendPoint {
  const AnalyticsTrendPoint({
    required this.label,
    required this.income,
    required this.expense,
  });

  final String label;
  final double income;
  final double expense;
}

class AnalyticsBreakdown {
  const AnalyticsBreakdown({
    required this.id,
    required this.label,
    required this.percentage,
    required this.amount,
  });

  final String id;
  final String label;
  final double percentage;
  final double amount;
}
