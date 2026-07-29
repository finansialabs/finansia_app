import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/presentation/widgets/app_back_button.dart';
import '../../../../shared/presentation/widgets/app_clipped_sheet.dart';
import '../../../../shared/presentation/widgets/app_confirmation_dialog.dart';
import '../../../../shared/presentation/widgets/app_glass_surface.dart';
import '../../../../shared/presentation/widgets/app_main_page_header.dart';
import '../../../../shared/presentation/widgets/skeleton_shimmer.dart';
import '../../../../shared/utils/currency_formatter.dart';
import '../../../../shared/utils/date_formatter.dart';
import '../../domain/entities/bill_entity.dart';
import '../bill_presenter.dart';
import '../providers/bills_controller.dart';

class BillDetailPage extends ConsumerWidget {
  const BillDetailPage({required this.billId, super.key});

  final String billId;

  Future<void> _markPaid(
    BuildContext context,
    WidgetRef ref,
    BillEntity bill,
  ) async {
    final confirmed = await showAppConfirmationDialog(
      context: context,
      title: 'Tandai Tagihan Lunas?',
      message:
          'Pembayaran ${bill.name} akan dicatat sebagai lunas untuk siklus ini.',
      confirmLabel: 'Ya, Lunas',
    );
    if (!confirmed || !context.mounted) return;

    final success = await ref
        .read(billsControllerProvider.notifier)
        .markPaid(bill.id, DateTime.now());
    if (!context.mounted) return;
    if (success) {
      ref.invalidate(billDetailProvider(bill.id));
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tagihan berhasil ditandai lunas.')),
      );
      return;
    }
    final error = ref.read(billsControllerProvider).mutationError;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(error ?? 'Gagal memperbarui tagihan.')),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detail = ref.watch(billDetailProvider(billId));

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
                title: 'Detail Tagihan',
                leading: AppBackButton(light: true),
              ),
              Expanded(
                child: detail.when(
                  loading: () => const _DetailLoading(),
                  error: (error, stackTrace) => _DetailError(
                    onRetry: () => ref.invalidate(
                      billDetailProvider(billId),
                    ),
                  ),
                  data: (bill) => _DetailContent(
                    bill: bill,
                    isMutating: ref.watch(
                      billsControllerProvider.select(
                        (state) => state.isMutating,
                      ),
                    ),
                    onMarkPaid: () => _markPaid(context, ref, bill),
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

class _DetailContent extends StatelessWidget {
  const _DetailContent({
    required this.bill,
    required this.isMutating,
    required this.onMarkPaid,
  });

  final BillEntity bill;
  final bool isMutating;
  final VoidCallback onMarkPaid;

  @override
  Widget build(BuildContext context) {
    final status = bill.statusAt(DateTime.now());
    final statusColor = billStatusColor(status);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 18),
          child: AppGlassSurface(
            level: AppGlassLevel.prominent,
            height: 166,
            radius: 28,
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    color: AppColors.glassWhite.withValues(alpha: 0.18),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.glassWhite.withValues(alpha: 0.28),
                    ),
                  ),
                  child: Icon(
                    billCategoryIcon(bill.category),
                    color: AppColors.glassWhite,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        bill.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.glassWhite,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          CurrencyFormatter.rupiah(bill.amount),
                          style: const TextStyle(
                            color: AppColors.glassWhite,
                            fontSize: 26,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: statusColor.withValues(alpha: 0.88),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          status.label,
                          style: const TextStyle(
                            color: AppColors.glassWhite,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: AppClippedSheet(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 30, 24, 36),
              children: [
                const Text(
                  'Informasi Tagihan',
                  style: TextStyle(
                    color: AppColors.neutral900,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 18),
                _DetailRow(
                  icon: Icons.category_rounded,
                  label: 'Kategori',
                  value: bill.category.label,
                ),
                _DetailRow(
                  icon: Icons.event_rounded,
                  label: 'Jatuh Tempo',
                  value: DateFormatter.mediumDate(bill.dueDate),
                ),
                _DetailRow(
                  icon: Icons.repeat_rounded,
                  label: 'Frekuensi',
                  value: bill.frequency.label,
                ),
                _DetailRow(
                  icon: Icons.account_balance_wallet_rounded,
                  label: 'Dompet Pembayaran',
                  value: bill.paymentWallet,
                ),
                _DetailRow(
                  icon: bill.reminderEnabled
                      ? Icons.notifications_active_rounded
                      : Icons.notifications_off_rounded,
                  label: 'Pengingat',
                  value: bill.reminderEnabled ? 'Aktif' : 'Nonaktif',
                ),
                if (bill.note != null && bill.note!.isNotEmpty)
                  _DetailRow(
                    icon: Icons.notes_rounded,
                    label: 'Catatan',
                    value: bill.note!,
                  ),
                if (bill.paidAt != null)
                  _DetailRow(
                    icon: Icons.check_circle_rounded,
                    label: 'Dibayar Pada',
                    value: DateFormatter.mediumDate(bill.paidAt!),
                  ),
                if (status != BillStatus.paid) ...[
                  const SizedBox(height: 18),
                  SizedBox(
                    height: 52,
                    child: FilledButton.icon(
                      onPressed: isMutating ? null : onMarkPaid,
                      icon: isMutating
                          ? const SizedBox.square(
                              dimension: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.glassWhite,
                              ),
                            )
                          : const Icon(Icons.check_circle_rounded),
                      label: Text(
                        isMutating ? 'Memproses...' : 'Tandai Lunas',
                      ),
                    ),
                  ),
                ],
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
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppColors.primaryBackground,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primary, size: 21),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: AppColors.neutral500,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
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

class _DetailLoading extends StatelessWidget {
  const _DetailLoading();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(20, 10, 20, 0),
      child: Column(
        children: [
          SkeletonShimmer(height: 166, borderRadius: 28),
          SizedBox(height: 18),
          Expanded(child: SkeletonShimmer(borderRadius: 40)),
        ],
      ),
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
        label: const Text('Muat Ulang'),
      ),
    );
  }
}
