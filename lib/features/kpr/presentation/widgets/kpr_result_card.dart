import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/utils/currency_formatter.dart';
import '../../data/models/kpr_result_data.dart';

class KprResultCard extends StatelessWidget {
  final KprResultData data;

  const KprResultCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primary,
            AppColors.primaryDark.withValues(alpha: 0.90),
          ],
        ),
        border: Border.all(color: AppColors.glassWhite.withValues(alpha: 0.24)),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.24),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            'Perkiraan Cicilan per Bulan',
            style: TextStyle(
                color: AppColors.glassWhite70,
                fontSize: 14,
                fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Text(
            CurrencyFormatter.rupiah(data.cicilanPerBulan),
            style: const TextStyle(
                color: AppColors.glassWhite,
                fontSize: 32,
                fontWeight: FontWeight.bold),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Divider(color: AppColors.glassBorder, height: 1),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Pokok Kredit',
                      style: TextStyle(
                          color: AppColors.glassWhite70, fontSize: 12)),
                  const SizedBox(height: 4),
                  Text(
                    CurrencyFormatter.rupiah(data.pokokKredit),
                    style: const TextStyle(
                        color: AppColors.glassWhite,
                        fontSize: 14,
                        fontWeight: FontWeight.w600),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text('Estimasi Bunga',
                      style: TextStyle(
                          color: AppColors.glassWhite70, fontSize: 12)),
                  const SizedBox(height: 4),
                  Text(
                    CurrencyFormatter.rupiah(data.totalBunga),
                    style: const TextStyle(
                        color: AppColors.glassWhite,
                        fontSize: 14,
                        fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
