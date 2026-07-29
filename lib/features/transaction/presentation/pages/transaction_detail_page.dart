import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/presentation/widgets/app_balance_hero_card.dart';
import '../../../../shared/presentation/widgets/app_back_button.dart';
import '../../../../shared/presentation/widgets/app_clipped_sheet.dart';
import '../../../../shared/presentation/widgets/app_main_page_header.dart';
import '../../../../shared/presentation/widgets/skeleton_shimmer.dart';
import '../../../../shared/utils/currency_formatter.dart';
import '../../../../shared/utils/date_formatter.dart';
import '../../domain/entities/transaction_entity.dart';
import '../providers/transaction_history_controller.dart';

class TransactionDetailPage extends ConsumerStatefulWidget {
  const TransactionDetailPage({required this.transactionId, super.key});

  final String? transactionId;

  @override
  ConsumerState<TransactionDetailPage> createState() =>
      _TransactionDetailPageState();
}

class _TransactionDetailPageState extends ConsumerState<TransactionDetailPage> {
  bool _isAmountVisible = true;

  @override
  Widget build(BuildContext context) {
    final transactionId = widget.transactionId;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: AppColors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: AppColors.transparent,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              const AppMainPageHeader(
                title: 'Detail Transaksi',
                leading: AppBackButton(light: true),
              ),
              if (transactionId == null)
                const Expanded(child: _MissingTransaction())
              else
                Expanded(
                  child:
                      ref.watch(transactionDetailProvider(transactionId)).when(
                            loading: () => const _DetailSkeleton(),
                            error: (error, stackTrace) => _DetailError(
                              onRetry: () {
                                ref.invalidate(
                                  transactionDetailProvider(transactionId),
                                );
                              },
                            ),
                            data: _buildDetail,
                          ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetail(TransactionEntity transaction) {
    final color = _colorForType(transaction.type);
    final amount = transaction.type == TransactionType.transfer
        ? CurrencyFormatter.rupiah(transaction.amount)
        : CurrencyFormatter.signedRupiah(
            transaction.amount,
            isPositive: transaction.type == TransactionType.income,
          );

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 4, 24, 20),
          child: AppBalanceHeroCard(
            label: transaction.type.label,
            amount: amount,
            isAmountVisible: _isAmountVisible,
            onVisibilityToggle: () {
              setState(() => _isAmountVisible = !_isAmountVisible);
            },
            footer: Row(
              children: [
                Icon(_iconForType(transaction.type), color: color, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    transaction.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.glassWhite,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  transaction.category,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    color: AppColors.glassWhite70,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: AppClippedSheet(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 30, 24, 40),
              children: [
                const Text(
                  'Informasi Transaksi',
                  style: TextStyle(
                    color: AppColors.neutral900,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 18),
                _DetailRow(
                  icon: Icons.category_outlined,
                  label: 'Kategori',
                  value: transaction.category,
                ),
                _DetailRow(
                  icon: Icons.calendar_month_rounded,
                  label: 'Tanggal',
                  value: DateFormatter.mediumDate(transaction.date),
                ),
                _DetailRow(
                  icon: Icons.schedule_rounded,
                  label: 'Waktu',
                  value: _formatTime(transaction.date),
                ),
                _DetailRow(
                  icon: Icons.account_balance_wallet_outlined,
                  label: transaction.type == TransactionType.income
                      ? 'Dompet Tujuan'
                      : 'Dompet Sumber',
                  value: transaction.sourceWallet,
                ),
                if (transaction.destinationWallet != null)
                  _DetailRow(
                    icon: Icons.move_to_inbox_outlined,
                    label: 'Dompet Tujuan',
                    value: transaction.destinationWallet!,
                  ),
                _DetailRow(
                  icon: Icons.tag_rounded,
                  label: 'ID Transaksi',
                  value: transaction.id,
                ),
                const SizedBox(height: 22),
                const Text(
                  'Catatan',
                  style: TextStyle(
                    color: AppColors.neutral900,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.neutral100,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    transaction.note?.trim().isNotEmpty == true
                        ? transaction.note!
                        : 'Tidak ada catatan.',
                    style: const TextStyle(
                      color: AppColors.neutral600,
                      fontSize: 12,
                      height: 1.55,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 11),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primary, size: 20),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: AppColors.neutral500,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.neutral900,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailSkeleton extends StatelessWidget {
  const _DetailSkeleton();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(24, 4, 24, 20),
          child: CardSkeleton(height: 132, borderRadius: 28),
        ),
        Expanded(
          child: AppClippedSheet(
            child: Padding(
              padding: EdgeInsets.fromLTRB(24, 30, 24, 40),
              child: Column(
                children: [
                  SkeletonShimmer(height: 56, borderRadius: 14),
                  SizedBox(height: 12),
                  SkeletonShimmer(height: 56, borderRadius: 14),
                  SizedBox(height: 12),
                  SkeletonShimmer(height: 56, borderRadius: 14),
                  SizedBox(height: 12),
                  SkeletonShimmer(height: 56, borderRadius: 14),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _DetailError extends StatelessWidget {
  const _DetailError({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: FilledButton.icon(
        onPressed: onRetry,
        icon: const Icon(Icons.refresh_rounded),
        label: const Text('Coba Lagi'),
      ),
    );
  }
}

class _MissingTransaction extends StatelessWidget {
  const _MissingTransaction();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Data transaksi tidak tersedia.',
        style: TextStyle(
          color: AppColors.glassWhite,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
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

IconData _iconForType(TransactionType type) {
  switch (type) {
    case TransactionType.expense:
      return Icons.arrow_upward_rounded;
    case TransactionType.income:
      return Icons.arrow_downward_rounded;
    case TransactionType.transfer:
      return Icons.swap_horiz_rounded;
  }
}

String _formatTime(DateTime value) {
  final hour = value.hour.toString().padLeft(2, '0');
  final minute = value.minute.toString().padLeft(2, '0');
  return '$hour:$minute WITA';
}
