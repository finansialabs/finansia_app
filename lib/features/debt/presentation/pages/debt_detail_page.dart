import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/utils/currency_formatter.dart';
import '../../../../shared/presentation/widgets/app_glass_icon_button.dart';
import '../../../../shared/presentation/widgets/app_main_page_header.dart';
import '../../domain/entities/debt_entity.dart';
import '../../data/models/debt_model.dart';
import '../providers/debt_controller.dart';

class DebtDetailPage extends ConsumerWidget {
  const DebtDetailPage({super.key, this.debtId});

  final String? debtId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(debtControllerProvider);
    final debt = state.debts.firstWhere(
      (d) => d.id == debtId,
      orElse: () => state.debts.first,
    );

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
              AppMainPageHeader.detail(
                title: 'Detail Utang',
                detailSideWidth: 88,
                action: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AppGlassIconButton(
                      tooltip: 'Edit',
                      onPressed: () => context.push('/debt/edit', extra: debt),
                      icon: Icons.edit_rounded,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      _DebtHeaderCard(debt: debt),
                      const SizedBox(height: 16),
                      _DebtProgressCard(debt: debt),
                      const SizedBox(height: 16),
                      _DebtDetailsCard(debt: debt),
                      const SizedBox(height: 32),
                    ],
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

class _DebtHeaderCard extends StatelessWidget {
  const _DebtHeaderCard({required this.debt});

  final DebtEntity debt;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.neutral900.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: _getTypeColor(debt.type).withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              _getTypeIcon(debt.type),
              color: _getTypeColor(debt.type),
              size: 30,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            debt.name,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.neutral900,
            ),
            textAlign: TextAlign.center,
          ),
          if (debt.creditorName != null) ...[
            const SizedBox(height: 4),
            Text(
              debt.creditorName!,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.neutral500,
              ),
            ),
          ],
          const SizedBox(height: 16),
          Text(
            CurrencyFormatter.rupiah(debt.remainingAmount),
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: debt.isOverdue ? AppColors.error : AppColors.primary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Sisa Utang',
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.neutral500,
            ),
          ),
        ],
      ),
    );
  }

  Color _getTypeColor(DebtType type) {
    switch (type) {
      case DebtType.personal:
        return AppColors.info;
      case DebtType.loan:
        return AppColors.primary;
      case DebtType.creditCard:
        return AppColors.warning;
      case DebtType.other:
        return AppColors.neutral600;
    }
  }

  IconData _getTypeIcon(DebtType type) {
    switch (type) {
      case DebtType.personal:
        return Icons.person_rounded;
      case DebtType.loan:
        return Icons.account_balance_rounded;
      case DebtType.creditCard:
        return Icons.credit_card_rounded;
      case DebtType.other:
        return Icons.more_horiz_rounded;
    }
  }
}

class _DebtProgressCard extends StatelessWidget {
  const _DebtProgressCard({required this.debt});

  final DebtEntity debt;

  @override
  Widget build(BuildContext context) {
    final progress = debt.progress;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.neutral900.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Progress Pembayaran',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.neutral900,
            ),
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: AppColors.neutral200,
              valueColor: AlwaysStoppedAnimation<Color>(
                debt.isOverdue ? AppColors.error : AppColors.primary,
              ),
              minHeight: 10,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Dibayar',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.neutral500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    CurrencyFormatter.rupiah(debt.paidAmount),
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.success,
                    ),
                  ),
                ],
              ),
              Text(
                '${(progress * 100).toStringAsFixed(0)}%',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: debt.isOverdue ? AppColors.error : AppColors.primary,
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    'Total',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.neutral500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    CurrencyFormatter.rupiah(debt.amount),
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.neutral700,
                    ),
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

class _DebtDetailsCard extends StatelessWidget {
  const _DebtDetailsCard({required this.debt});

  final DebtEntity debt;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.neutral900.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Detail Utang',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.neutral900,
            ),
          ),
          const SizedBox(height: 16),
          _DetailRow(
            label: 'Jenis Utang',
            value: _getTypeName(debt.type),
          ),
          _DetailRow(
            label: 'Status',
            value: _getStatusName(debt.status),
            valueColor: debt.isOverdue ? AppColors.error : null,
          ),
          _DetailRow(
            label: 'Tanggal Dibuat',
            value: _formatDate(debt.createdAt),
          ),
          if (debt.dueDate != null)
            _DetailRow(
              label: 'Jatuh Tempo',
              value: _formatDate(debt.dueDate!),
              valueColor: debt.isOverdue ? AppColors.error : null,
            ),
          if (debt.paidAt != null)
            _DetailRow(
              label: 'Tanggal Dibayar',
              value: _formatDate(debt.paidAt!),
              valueColor: AppColors.success,
            ),
          if (debt.description != null && debt.description!.isNotEmpty) ...[
            const SizedBox(height: 12),
            const Text(
              'Deskripsi',
              style: TextStyle(
                fontSize: 12,
                color: AppColors.neutral500,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              debt.description!,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.neutral700,
              ),
            ),
          ],
          if (debt.interestRate != null) ...[
            const SizedBox(height: 12),
            _DetailRow(
              label: 'Suku Bunga',
              value: '${debt.interestRate}% per tahun',
            ),
          ],
          if (debt.installmentMonths != null) ...[
            _DetailRow(
              label: 'Tenor',
              value: '${debt.installmentMonths} bulan',
            ),
          ],
        ],
      ),
    );
  }

  String _getTypeName(DebtType type) {
    switch (type) {
      case DebtType.personal:
        return 'Pribadi';
      case DebtType.loan:
        return 'Pinjaman';
      case DebtType.creditCard:
        return 'Kartu Kredit';
      case DebtType.other:
        return 'Lainnya';
    }
  }

  String _getStatusName(DebtStatus status) {
    switch (status) {
      case DebtStatus.active:
        return 'Aktif';
      case DebtStatus.paid:
        return 'Lunas';
      case DebtStatus.overdue:
        return 'Terlambat';
    }
  }

  String _formatDate(DateTime date) {
    final months = [
      'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
      'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    required this.value,
    this.valueColor,
  });

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.neutral500,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: valueColor ?? AppColors.neutral900,
            ),
          ),
        ],
      ),
    );
  }
}
