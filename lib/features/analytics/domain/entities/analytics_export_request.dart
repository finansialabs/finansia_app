import 'analytics_filter.dart';
import 'analytics_narrative.dart';
import 'analytics_report.dart';

enum AnalyticsExportFormat { pdf, xls }

class AnalyticsExportRequest {
  const AnalyticsExportRequest({
    required this.format,
    required this.filter,
    required this.report,
    required this.narrative,
  });

  final AnalyticsExportFormat format;
  final AnalyticsFilter filter;
  final AnalyticsReport report;
  final AnalyticsNarrative narrative;
}
