import '../../../../core/errors/app_failure.dart';
import '../../../../core/result/app_result.dart';
import '../../domain/entities/analytics_filter.dart';
import '../../domain/entities/analytics_report.dart';
import '../../domain/repositories/analytics_repository.dart';
import '../datasources/analytics_data_source.dart';

class AnalyticsRepositoryImpl implements AnalyticsRepository {
  const AnalyticsRepositoryImpl(this._dataSource);

  final AnalyticsDataSource _dataSource;

  @override
  Future<AppResult<AnalyticsReport>> getReport(AnalyticsFilter filter) async {
    try {
      final model = await _dataSource.getReport(filter);
      return AppSuccess<AnalyticsReport>(model.toEntity());
    } catch (error) {
      return AppError<AnalyticsReport>(
        AppFailure('Gagal memuat laporan keuangan.', cause: error),
      );
    }
  }
}
