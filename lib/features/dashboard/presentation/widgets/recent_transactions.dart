import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/utils/currency_formatter.dart';
import '../../data/models/transaction_data.dart';
import '../mock/mock_dashboard_data.dart';

/// Widget Transaksi Terakhir - Simple list dengan 5 transaksi terakhir.
/// Format: [Icon] Title                    Amount
///              Subtitle (tanggal . waktu)
class RecentTransactions extends StatelessWidget {
  const RecentTransactions({super.key});

  // Ambil 5 transaksi terakhir
  List<TransactionData> get _recentTransactions {
    return mockTransactions.take(5).toList();
  }

  String _formatSubtitle(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final transactionDate = DateTime(date.year, date.month, date.day);

    if (transactionDate == today) {
      return 'Hari ini . ${_formatTime(date)}';
    } else if (transactionDate == today.subtract(const Duration(days: 1))) {
      return 'Kemarin . ${_formatTime(date)}';
    } else {
      return '${_formatDate(date)} . ${_formatTime(date)}';
    }
  }

  String _formatDate(DateTime date) {
    const months = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember'
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  String _formatTime(DateTime date) {
    return '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Transaksi Terakhir',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.neutral900,
                ),
              ),
              TextButton(
                onPressed: () => context.push('/transaction'),
                child: const Text(
                  'Lihat Semua',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Simple list (no card)
          Column(
            children: [
              ...List.generate(_recentTransactions.length, (index) {
                final tx = _recentTransactions[index];
                final isIncome = tx.isIncome;
                final transactionColor =
                    isIncome ? AppColors.success : AppColors.error;
                final amountPrefix = isIncome ? '+ ' : '- ';
                final formattedAmount =
                    '$amountPrefix${CurrencyFormatter.rupiah(tx.amount).replaceAll('Rp ', '')}';

                return Column(
                  children: [
                    // Transaction item
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      child: Row(
                        children: [
                          // Icon
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: transactionColor.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              tx.icon,
                              color: transactionColor,
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: 14),

                          // Title + Subtitle
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  tx.title,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.neutral900,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  _formatSubtitle(tx.date),
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Amount
                          Text(
                            formattedAmount,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: transactionColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              }),
            ],
          ),
        ],
      ),
    );
  }
}
