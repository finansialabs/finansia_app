import '../../domain/entities/analytics_filter.dart';
import '../../domain/entities/analytics_narrative.dart';
import '../../domain/entities/analytics_report.dart';

enum AnalyticsStatus { loading, data, empty, error }

class AnalyticsState {
  const AnalyticsState({
    this.status = AnalyticsStatus.loading,
    this.filter = const AnalyticsFilter(),
    this.report,
    this.narrative,
    this.errorMessage,
  });

  final AnalyticsStatus status;
  final AnalyticsFilter filter;
  final AnalyticsReport? report;
  final AnalyticsNarrative? narrative;
  final String? errorMessage;

  AnalyticsState copyWith({
    AnalyticsStatus? status,
    AnalyticsFilter? filter,
    AnalyticsReport? report,
    AnalyticsNarrative? narrative,
    String? errorMessage,
    bool clearReport = false,
    bool clearError = false,
  }) {
    return AnalyticsState(
      status: status ?? this.status,
      filter: filter ?? this.filter,
      report: clearReport ? null : report ?? this.report,
      narrative: clearReport ? null : narrative ?? this.narrative,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}
