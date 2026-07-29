import '../../domain/entities/analytics_filter.dart';
import '../models/analytics_report_model.dart';

abstract interface class AnalyticsDataSource {
  Future<AnalyticsReportModel> getReport(AnalyticsFilter filter);
}
