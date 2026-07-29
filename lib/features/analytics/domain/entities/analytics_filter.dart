enum AnalyticsPeriod { month, quarter, all, custom }

class AnalyticsFilter {
  const AnalyticsFilter({
    this.period = AnalyticsPeriod.month,
    this.startDate,
    this.endDate,
  });

  final AnalyticsPeriod period;
  final DateTime? startDate;
  final DateTime? endDate;

  bool get hasCustomRange =>
      period == AnalyticsPeriod.custom && startDate != null && endDate != null;

  AnalyticsFilter copyWith({
    AnalyticsPeriod? period,
    DateTime? startDate,
    DateTime? endDate,
    bool clearDateRange = false,
  }) {
    return AnalyticsFilter(
      period: period ?? this.period,
      startDate: clearDateRange ? null : startDate ?? this.startDate,
      endDate: clearDateRange ? null : endDate ?? this.endDate,
    );
  }
}
