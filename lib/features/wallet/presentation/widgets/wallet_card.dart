import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/utils/currency_formatter.dart';
import '../../../../shared/utils/sensitive_value_masker.dart';
import '../../data/models/wallet_data.dart';
import 'wallet_brand_mark.dart';

/// Card saldo dompet dengan gradient solid agar tetap readable di list.
class WalletCard extends StatelessWidget {
  final WalletData wallet;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry margin;
  final bool isSensitiveDataVisible;
  final Widget? headerTrailing;

  const WalletCard({
    super.key,
    required this.wallet,
    this.onTap,
    this.margin = const EdgeInsets.only(bottom: 16),
    this.isSensitiveDataVisible = true,
    this.headerTrailing,
  });

  @override
  Widget build(BuildContext context) {
    final balance = wallet.balance.abs();
    final formattedBalance = CurrencyFormatter.rupiah(balance);
    final balanceText = isSensitiveDataVisible
        ? formattedBalance
        : SensitiveValueMasker.compactDigits(formattedBalance);
    final accountNumberText = isSensitiveDataVisible
        ? wallet.accountNumber
        : wallet.type == WalletType.cash
            ? 'Cash'
            : SensitiveValueMasker.digits(wallet.accountNumber);

    return Semantics(
      button: onTap != null,
      label: 'Buka detail ${wallet.name}',
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: margin,
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                wallet.color,
                wallet.color.withValues(alpha: 0.82),
              ],
            ),
            border: Border.all(color: AppColors.glassBorder, width: 1.5),
            boxShadow: [
              BoxShadow(
                color: wallet.color.withValues(alpha: 0.28),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    wallet.type.label,
                    style: const TextStyle(
                      color: AppColors.glassWhite70,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  headerTrailing ??
                      WalletBrandMark(
                        logoAsset: wallet.logoAsset,
                        fallbackIcon: wallet.icon,
                        backgroundColor: wallet.logoAsset == null
                            ? null
                            : AppColors.background,
                      ),
                ],
              ),
              const SizedBox(height: 18),
              Text(
                wallet.isCreditCard ? 'Tagihan Berjalan' : 'Saldo',
                style: const TextStyle(
                  color: AppColors.glassWhite70,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                balanceText,
                style: const TextStyle(
                  color: AppColors.glassWhite,
                  fontSize: 25,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      wallet.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.glassWhite,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    accountNumberText,
                    style: const TextStyle(
                      color: AppColors.glassWhite70,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
