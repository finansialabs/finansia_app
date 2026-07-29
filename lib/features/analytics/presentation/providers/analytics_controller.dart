import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/result/app_result.dart';
import '../../data/datasources/analytics_data_source.dart';
import '../../data/datasources/analytics_mock_data_source.dart';
import '../../data/repositories/analytics_repository_impl.dart';
import '../../domain/entities/analytics_filter.dart';
import '../../domain/entities/analytics_report.dart';
import '../../domain/repositories/analytics_repository.dart';
import '../../domain/usecases/build_analytics_narrative.dart';
import '../../domain/usecases/get_analytics_report.dart';
import 'analytics_state.dart';

final analyticsDataSourceProvider = Provider<AnalyticsDataSource>((ref) {
  return const AnalyticsMockDataSource();
});

final analyticsRepositoryProvider = Provider<AnalyticsRepository>((ref) {
  return AnalyticsRepositoryImpl(ref.watch(analyticsDataSourceProvider));
});

final getAnalyticsReportProvider = Provider<GetAnalyticsReport>((ref) {
  return GetAnalyticsReport(ref.watch(analyticsRepositoryProvider));
});

final buildAnalyticsNarrativeProvider =
    Provider<BuildAnalyticsNarrative>((ref) {
  return const BuildAnalyticsNarrative();
});

final analyticsControllerProvider =
    StateNotifierProvider.autoDispose<AnalyticsController, AnalyticsState>(
  (ref) => AnalyticsController(
    ref.watch(getAnalyticsReportProvider),
    ref.watch(buildAnalyticsNarrativeProvider),
  ),
);

class AnalyticsController extends StateNotifier<AnalyticsState> {
  AnalyticsController(this._getReport, this._buildNarrative)
      : super(const AnalyticsState()) {
    load();
  }

  final GetAnalyticsReport _getReport;
  final BuildAnalyticsNarrative _buildNarrative;
  int _requestGeneration = 0;

  Future<void> load([AnalyticsFilter? nextFilter]) async {
    final requestGeneration = ++_requestGeneration;
    final filter = nextFilter ?? state.filter;
    state = state.copyWith(
      status: AnalyticsStatus.loading,
      filter: filter,
      clearReport: true,
      clearError: true,
    );

    final result = await _getReport(filter);
    if (!mounted || requestGeneration != _requestGeneration) return;

    if (result is AppSuccess<AnalyticsReport>) {
      final report = result.data;
      state = state.copyWith(
        status: report.hasData ? AnalyticsStatus.data : AnalyticsStatus.empty,
        report: report,
        narrative: _buildNarrative(report),
        clearError: true,
      );
      return;
    }

    final failure = (result as AppError<AnalyticsReport>).failure;
    state = state.copyWith(
      status: AnalyticsStatus.error,
      errorMessage: failure.message,
      clearReport: true,
    );
  }

  Future<void> selectPeriod(AnalyticsPeriod period) {
    return load(
      AnalyticsFilter(period: period),
    );
  }

  Future<void> selectDateRange(DateTime start, DateTime end) {
    return load(
      AnalyticsFilter(
        period: AnalyticsPeriod.custom,
        startDate: start,
        endDate: end,
      ),
    );
  }

  Future<void> clearDateRange() {
    return selectPeriod(AnalyticsPeriod.month);
  }
}
