import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/utils/currency_formatter.dart';
import '../../../../shared/utils/sensitive_value_masker.dart';
import '../../domain/entities/analytics_narrative.dart';

class AnalyticsSummaryCard extends StatelessWidget {
  const AnalyticsSummaryCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    required this.isAmountVisible,
    super.key,
  });

  final String title;
  final double value;
  final IconData icon;
  final Color color;
  final bool isAmountVisible;

  @override
  Widget build(BuildContext context) {
    final formattedValue = CurrencyFormatter.rupiah(value);
    final displayedValue = isAmountVisible
        ? formattedValue
        : SensitiveValueMasker.compactDigits(formattedValue);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.neutral200),
        boxShadow: [
          BoxShadow(
            color: AppColors.neutral900.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 19),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.neutral600,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              displayedValue,
              maxLines: 1,
              style: const TextStyle(
                color: AppColors.neutral900,
                fontSize: 17,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AnalyticsSectionCard extends StatelessWidget {
  const AnalyticsSectionCard({
    required this.title,
    required this.subtitle,
    required this.child,
    super.key,
  });

  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.neutral200),
        boxShadow: [
          BoxShadow(
            color: AppColors.neutral900.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.neutral900,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Flexible(
                child: Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    color: AppColors.neutral500,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          child,
        ],
      ),
    );
  }
}

class AnalyticsNarrativePanel extends StatelessWidget {
  const AnalyticsNarrativePanel({required this.narrative, super.key});

  final AnalyticsNarrative narrative;

  @override
  Widget build(BuildContext context) {
    final color = _toneColor(narrative.tone);
    final icon = _toneIcon(narrative.tone);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(13),
          ),
          child: Icon(icon, color: color, size: 22),
        ),
        const SizedBox(width: 13),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                narrative.title,
                style: const TextStyle(
                  color: AppColors.neutral900,
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                narrative.message,
                style: const TextStyle(
                  color: AppColors.neutral600,
                  fontSize: 11,
                  height: 1.45,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

Color _toneColor(AnalyticsNarrativeTone tone) {
  switch (tone) {
    case AnalyticsNarrativeTone.positive:
      return AppColors.success;
    case AnalyticsNarrativeTone.caution:
      return AppColors.warning;
    case AnalyticsNarrativeTone.neutral:
      return AppColors.info;
  }
}

IconData _toneIcon(AnalyticsNarrativeTone tone) {
  switch (tone) {
    case AnalyticsNarrativeTone.positive:
      return Icons.trending_up_rounded;
    case AnalyticsNarrativeTone.caution:
      return Icons.priority_high_rounded;
    case AnalyticsNarrativeTone.neutral:
      return Icons.auto_awesome_rounded;
  }
}
