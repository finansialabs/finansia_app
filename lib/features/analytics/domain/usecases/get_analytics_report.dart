import '../../../../core/result/app_result.dart';
import '../entities/analytics_filter.dart';
import '../entities/analytics_report.dart';
import '../repositories/analytics_repository.dart';

class GetAnalyticsReport {
  const GetAnalyticsReport(this._repository);

  final AnalyticsRepository _repository;

  Future<AppResult<AnalyticsReport>> call(AnalyticsFilter filter) {
    return _repository.getReport(filter);
  }
}
