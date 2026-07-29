import '../../../../core/result/app_result.dart';
import '../entities/analytics_filter.dart';
import '../entities/analytics_report.dart';

abstract interface class AnalyticsRepository {
  Future<AppResult<AnalyticsReport>> getReport(AnalyticsFilter filter);
}
