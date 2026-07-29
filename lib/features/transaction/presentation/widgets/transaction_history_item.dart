import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/utils/currency_formatter.dart';
import '../../domain/entities/transaction_entity.dart';

class TransactionHistoryItem extends StatelessWidget {
  const TransactionHistoryItem({
    required this.transaction,
    required this.onTap,
    super.key,
  });

  final TransactionEntity transaction;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = _colorForType(transaction.type);
    final amount = transaction.type == TransactionType.transfer
        ? CurrencyFormatter.rupiah(transaction.amount)
        : CurrencyFormatter.signedRupiah(
            transaction.amount,
            isPositive: transaction.type == TransactionType.income,
          );

    return Semantics(
      button: true,
      label: 'Buka detail ${transaction.title}',
      child: Material(
        color: AppColors.background,
        clipBehavior: Clip.hardEdge,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.neutral200),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(14),
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Icon(
                    _iconForTransaction(transaction),
                    color: color,
                    size: 21,
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      transaction.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.neutral900,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _subtitle(transaction),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.neutral500,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Padding(
                padding: const EdgeInsets.only(right: 14),
                child: Text(
                  amount,
                  maxLines: 1,
                  style: TextStyle(
                    color: color,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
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

String _subtitle(TransactionEntity transaction) {
  if (transaction.type == TransactionType.transfer) {
    return '${transaction.sourceWallet} ke ${transaction.destinationWallet}';
  }
  return '${transaction.category} - ${transaction.sourceWallet}';
}

Color _colorForType(TransactionType type) {
  switch (type) {
    case TransactionType.expense:
      return AppColors.error;
    case TransactionType.income:
      return AppColors.success;
    case TransactionType.transfer:
      return AppColors.info;
  }
}

IconData _iconForTransaction(TransactionEntity transaction) {
  if (transaction.type == TransactionType.income) {
    return Icons.work_rounded;
  }
  if (transaction.type == TransactionType.transfer) {
    return Icons.swap_horiz_rounded;
  }

  switch (transaction.category) {
    case 'Makanan & Minuman':
      return Icons.restaurant_rounded;
    case 'Transportasi':
      return Icons.directions_car_rounded;
    case 'Tagihan':
      return Icons.receipt_long_rounded;
    case 'Kebutuhan Pokok':
      return Icons.shopping_cart_rounded;
    default:
      return Icons.payments_rounded;
  }
}
