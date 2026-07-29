import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/presentation/widgets/app_glass_surface.dart';
import '../../../../shared/utils/currency_formatter.dart';

class BillsSummaryCard extends StatelessWidget {
  const BillsSummaryCard({
    required this.unpaidTotal,
    required this.paidCount,
    required this.overdueCount,
    super.key,
  });

  final double unpaidTotal;
  final int paidCount;
  final int overdueCount;

  @override
  Widget build(BuildContext context) {
    return AppGlassSurface(
      level: AppGlassLevel.prominent,
      height: 142,
      radius: 28,
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.receipt_long_rounded,
                color: AppColors.glassWhite,
                size: 20,
              ),
              SizedBox(width: 8),
              Text(
                'Tagihan Belum Lunas',
                style: TextStyle(
                  color: AppColors.glassWhite70,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              CurrencyFormatter.rupiah(unpaidTotal),
              style: const TextStyle(
                color: AppColors.glassWhite,
                fontSize: 28,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const Spacer(),
          Row(
            children: [
              _SummaryMetric(
                icon: Icons.check_circle_rounded,
                label: '$paidCount lunas',
                color: AppColors.primaryLight,
              ),
              const SizedBox(width: 18),
              _SummaryMetric(
                icon: Icons.error_rounded,
                label: '$overdueCount terlambat',
                color: overdueCount > 0
                    ? AppColors.premium
                    : AppColors.glassWhite70,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SummaryMetric extends StatelessWidget {
  const _SummaryMetric({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 15),
        const SizedBox(width: 5),
        Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
