import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/utils/currency_formatter.dart';
import '../mock/mock_dashboard_data.dart';

class HeaderBalanceCard extends StatefulWidget {
  const HeaderBalanceCard({super.key});

  @override
  State<HeaderBalanceCard> createState() => _HeaderBalanceCardState();
}

class _HeaderBalanceCardState extends State<HeaderBalanceCard> {
  bool _isBalanceVisible = true;

  void _toggleBalanceVisibility() {
    setState(() {
      _isBalanceVisible = !_isBalanceVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    final balanceText = _isBalanceVisible
        ? CurrencyFormatter.rupiah(mockDashboardBalance.totalBalance)
        : 'Rp *********';

    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(22, 16, 22, 18),
          decoration: BoxDecoration(
            color: AppColors.glassWhite.withValues(alpha: 0.28),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: AppColors.glassWhite.withValues(alpha: 0.30),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Total Saldo',
                      style: TextStyle(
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
                        balanceText,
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
              InkWell(
                onTap: _toggleBalanceVisibility,
                borderRadius: BorderRadius.circular(20),
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: Icon(
                    _isBalanceVisible
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    color: AppColors.glassWhite.withValues(alpha: 0.88),
                    size: 24,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
