import 'package:finansia_app/core/result/app_result.dart';
import 'package:finansia_app/features/analytics/data/datasources/analytics_mock_data_source.dart';
import 'package:finansia_app/features/analytics/data/repositories/analytics_repository_impl.dart';
import 'package:finansia_app/features/analytics/domain/entities/analytics_filter.dart';
import 'package:finansia_app/features/analytics/domain/entities/analytics_report.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const repository = AnalyticsRepositoryImpl(AnalyticsMockDataSource());

  test('returns the monthly analytics report', () async {
    final result = await repository.getReport(const AnalyticsFilter());

    expect(result, isA<AppSuccess<AnalyticsReport>>());
    final report = (result as AppSuccess<AnalyticsReport>).data;
    expect(report.income, 12750000);
    expect(report.expense, 8450000);
    expect(report.expenseCategories, hasLength(4));
    expect(report.netCashflow, 4300000);
  });

  test('scales a custom report to its inclusive date range', () async {
    final result = await repository.getReport(
      AnalyticsFilter(
        period: AnalyticsPeriod.custom,
        startDate: DateTime(2026, 7, 1),
        endDate: DateTime(2026, 7, 30),
      ),
    );

    final report = (result as AppSuccess<AnalyticsReport>).data;
    expect(report.income, 12750000);
    expect(report.trend, hasLength(4));
    expect(report.incomeSources.first.amount, 8925000);
  });

  test('wraps an invalid custom range in AppError', () async {
    final result = await repository.getReport(
      AnalyticsFilter(
        period: AnalyticsPeriod.custom,
        startDate: DateTime(2026, 7, 20),
        endDate: DateTime(2026, 7, 1),
      ),
    );

    expect(result, isA<AppError<AnalyticsReport>>());
  });
}
