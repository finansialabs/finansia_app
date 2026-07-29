import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/utils/date_formatter.dart';
import '../domain/entities/analytics_export_request.dart';
import '../domain/entities/analytics_filter.dart';

extension AnalyticsPeriodPresentation on AnalyticsPeriod {
  String get label {
    switch (this) {
      case AnalyticsPeriod.month:
        return 'Bulan Ini';
      case AnalyticsPeriod.quarter:
        return '3 Bulan';
      case AnalyticsPeriod.all:
        return 'Semua';
      case AnalyticsPeriod.custom:
        return 'Rentang Tanggal';
    }
  }

  String get summaryLabel {
    switch (this) {
      case AnalyticsPeriod.month:
        return 'Bulan Ini';
      case AnalyticsPeriod.quarter:
        return '3 Bulan Terakhir';
      case AnalyticsPeriod.all:
        return 'Semua Periode';
      case AnalyticsPeriod.custom:
        return 'Rentang Tanggal';
    }
  }
}

extension AnalyticsFilterPresentation on AnalyticsFilter {
  String get displayLabel {
    if (hasCustomRange) {
      return DateFormatter.dateRange(startDate!, endDate!);
    }
    return period.summaryLabel;
  }
}

extension AnalyticsExportFormatPresentation on AnalyticsExportFormat {
  String get extension {
    switch (this) {
      case AnalyticsExportFormat.pdf:
        return '.pdf';
      case AnalyticsExportFormat.xls:
        return '.xls';
    }
  }

  String get label => 'Export $extension';
}

Color analyticsBreakdownColor(String id) {
  switch (id) {
    case 'food':
      return AppColors.error;
    case 'transport':
      return AppColors.info;
    case 'shopping':
      return AppColors.warning;
    case 'salary':
      return AppColors.primary;
    case 'freelance':
      return AppColors.info;
    case 'bonus':
      return AppColors.warning;
    default:
      return AppColors.teal;
  }
}
