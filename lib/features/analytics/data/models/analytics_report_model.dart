import '../../domain/entities/analytics_report.dart';

class AnalyticsReportModel {
  const AnalyticsReportModel({
    required this.income,
    required this.expense,
    required this.trend,
    required this.expenseCategories,
    required this.incomeSources,
  });

  final double income;
  final double expense;
  final List<AnalyticsTrendPointModel> trend;
  final List<AnalyticsBreakdownModel> expenseCategories;
  final List<AnalyticsBreakdownModel> incomeSources;

  AnalyticsReport toEntity() {
    return AnalyticsReport(
      income: income,
      expense: expense,
      trend: trend.map((item) => item.toEntity()).toList(growable: false),
      expenseCategories: expenseCategories
          .map((item) => item.toEntity())
          .toList(growable: false),
      incomeSources:
          incomeSources.map((item) => item.toEntity()).toList(growable: false),
    );
  }
}

class AnalyticsTrendPointModel {
  const AnalyticsTrendPointModel({
    required this.label,
    required this.income,
    required this.expense,
  });

  final String label;
  final double income;
  final double expense;

  AnalyticsTrendPoint toEntity() {
    return AnalyticsTrendPoint(
      label: label,
      income: income,
      expense: expense,
    );
  }
}

class AnalyticsBreakdownModel {
  const AnalyticsBreakdownModel({
    required this.id,
    required this.label,
    required this.percentage,
    required this.amount,
  });

  final String id;
  final String label;
  final double percentage;
  final double amount;

  AnalyticsBreakdown toEntity() {
    return AnalyticsBreakdown(
      id: id,
      label: label,
      percentage: percentage,
      amount: amount,
    );
  }
}
