import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../utils/sensitive_value_masker.dart';
import 'app_glass_surface.dart';

class AppBalanceHeroCard extends StatelessWidget {
  const AppBalanceHeroCard({
    required this.label,
    required this.amount,
    required this.isAmountVisible,
    required this.onVisibilityToggle,
    super.key,
    this.hiddenAmount,
    this.footer,
  });

  final String label;
  final String amount;
  final bool isAmountVisible;
  final VoidCallback onVisibilityToggle;
  final String? hiddenAmount;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final displayedAmount = isAmountVisible
        ? amount
        : hiddenAmount ?? SensitiveValueMasker.compactDigits(amount);

    return AppGlassSurface(
      level: AppGlassLevel.prominent,
      radius: 28,
      blur: 16,
      color: AppColors.glassWhite.withValues(alpha: 0.28),
      borderColor: AppColors.glassWhite.withValues(alpha: 0.30),
      padding: const EdgeInsets.fromLTRB(22, 16, 22, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      label,
                      style: const TextStyle(
                        color: AppColors.glassWhite,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        displayedAmount,
                        maxLines: 1,
                        style: const TextStyle(
                          color: AppColors.glassWhite,
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Tooltip(
                message:
                    isAmountVisible ? 'Sembunyikan saldo' : 'Tampilkan saldo',
                child: InkWell(
                  onTap: onVisibilityToggle,
                  borderRadius: BorderRadius.circular(20),
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Icon(
                      isAmountVisible
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: AppColors.glassWhite.withValues(alpha: 0.88),
                      size: 24,
                    ),
                  ),
                ),
              ),
            ],
          ),
          if (footer != null) ...[
            const SizedBox(height: 18),
            SizedBox(width: double.infinity, child: footer!),
          ],
        ],
      ),
    );
  }
}
