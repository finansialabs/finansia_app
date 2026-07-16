import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/utils/currency_formatter.dart';
import '../../data/models/wallet_data.dart';

/// Card liquid glass untuk menampilkan data dompet.
/// Menggunakan blur effect dengan gradient transparan.
class WalletCard extends StatelessWidget {
  final WalletData wallet;

  const WalletCard({super.key, required this.wallet});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              // Gradient transparan mengikuti warna dompet
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  wallet.color,
                  wallet.color.withValues(alpha: 0.75),
                ],
              ),
              borderRadius: BorderRadius.circular(24),
              // Border liquid glass effect
              border: Border.all(
                color: AppColors.glassBorder,
                width: 1.5,
              ),
              // Shadow dengan warna dompet
              boxShadow: [
                BoxShadow(
                  color: wallet.color.withValues(alpha: 0.35),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Baris atas: Tipe & Ikon
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      wallet.type,
                      style: const TextStyle(
                        color: AppColors.glassWhite70,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.glassBorder,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        wallet.icon,
                        color: AppColors.glassWhite,
                        size: 24,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Label Saldo
                const Text(
                  'Saldo',
                  style: TextStyle(
                    color: AppColors.glassWhite70,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),

                // Nominal Saldo - menggunakan CurrencyFormatter
                Text(
                  CurrencyFormatter.rupiah(wallet.balance),
                  style: const TextStyle(
                    color: AppColors.glassWhite,
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 20),

                // Baris bawah: Nama & Nomor Rekening
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      wallet.name,
                      style: const TextStyle(
                        color: AppColors.glassWhite,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      wallet.accountNumber,
                      style: const TextStyle(
                        color: AppColors.glassWhite70,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
