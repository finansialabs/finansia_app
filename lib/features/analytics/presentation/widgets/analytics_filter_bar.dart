import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/presentation/widgets/app_glass_surface.dart';
import '../../../../shared/presentation/widgets/app_segmented_control.dart';
import '../../../../shared/utils/date_formatter.dart';
import '../../domain/entities/analytics_filter.dart';
import '../analytics_presenter.dart';

class AnalyticsFilterBar extends StatelessWidget {
  const AnalyticsFilterBar({
    required this.filter,
    required this.onPeriodChanged,
    required this.onDateRangeTap,
    required this.onClearDateRange,
    super.key,
  });

  final AnalyticsFilter filter;
  final ValueChanged<AnalyticsPeriod> onPeriodChanged;
  final VoidCallback onDateRangeTap;
  final VoidCallback onClearDateRange;

  @override
  Widget build(BuildContext context) {
    final hasCustomRange = filter.hasCustomRange;

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: AppSegmentedControl<AnalyticsPeriod>(
                selectedValue: hasCustomRange ? null : filter.period,
                onChanged: onPeriodChanged,
                items: const [
                  AnalyticsPeriod.month,
                  AnalyticsPeriod.quarter,
                  AnalyticsPeriod.all,
                ]
                    .map(
                      (period) => AppSegmentedControlItem<AnalyticsPeriod>(
                        value: period,
                        label: period.label,
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(width: 10),
            _DateRangeFilterButton(
              isActive: hasCustomRange,
              onTap: onDateRangeTap,
            ),
          ],
        ),
        if (hasCustomRange) ...[
          const SizedBox(height: 10),
          AppGlassSurface(
            level: AppGlassLevel.subtle,
            height: 40,
            radius: 14,
            blur: 10,
            color: AppColors.glassWhite.withValues(alpha: 0.42),
            borderColor: AppColors.glassWhite.withValues(alpha: 0.52),
            padding: const EdgeInsets.only(left: 12, right: 4),
            child: Row(
              children: [
                const Icon(
                  Icons.date_range_rounded,
                  color: AppColors.glassWhite,
                  size: 18,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    DateFormatter.dateRange(filter.startDate!, filter.endDate!),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.glassWhite,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'Hapus filter tanggal',
                  onPressed: onClearDateRange,
                  visualDensity: VisualDensity.compact,
                  icon: const Icon(
                    Icons.close_rounded,
                    color: AppColors.glassWhite,
                    size: 18,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _DateRangeFilterButton extends StatelessWidget {
  const _DateRangeFilterButton({
    required this.isActive,
    required this.onTap,
  });

  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: 'Filter tanggal',
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: AppGlassSurface(
          level: AppGlassLevel.chrome,
          width: 48,
          height: 44,
          radius: 16,
          blur: 12,
          color: AppColors.glassWhite.withValues(
            alpha: isActive ? 0.38 : 0.24,
          ),
          borderColor: AppColors.glassWhite.withValues(
            alpha: isActive ? 0.58 : 0.28,
          ),
          borderWidth: isActive ? 1.5 : 1,
          child: const Icon(
            Icons.tune_rounded,
            color: AppColors.glassWhite,
            size: 21,
          ),
        ),
      ),
    );
  }
}
