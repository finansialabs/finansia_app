import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/presentation/widgets/app_clipped_sheet.dart';
import '../../../../shared/presentation/widgets/app_glass_icon_button.dart';
import '../../../../shared/presentation/widgets/app_main_page_header.dart';
import '../../../../shared/presentation/widgets/app_segmented_control.dart';
import '../providers/bills_controller.dart';
import '../providers/bills_state.dart';
import '../widgets/bill_card.dart';
import '../widgets/bills_states.dart';
import '../widgets/bills_summary_card.dart';

class BillsListPage extends ConsumerWidget {
  const BillsListPage({
    this.isBottomNavigationActive = false,
    super.key,
  });

  final bool isBottomNavigationActive;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(billsControllerProvider);
    final controller = ref.read(billsControllerProvider.notifier);
    final now = DateTime.now();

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
              if (isBottomNavigationActive)
                AppMainPageHeader(
                  title: 'Tagihan',
                  action: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AppGlassIconButton(
                        tooltip: 'Kalender tagihan',
                        onPressed: () => context.push('/bills/calendar'),
                        icon: Icons.calendar_month_rounded,
                      ),
                      const SizedBox(width: 8),
                      AppGlassIconButton(
                        tooltip: 'Tambah tagihan',
                        onPressed: () => context.push('/bills/add'),
                        icon: Icons.add_rounded,
                      ),
                    ],
                  ),
                )
              else
                AppMainPageHeader.detail(
                  title: 'Tagihan',
                  detailSideWidth: 88,
                  action: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AppGlassIconButton(
                        tooltip: 'Kalender tagihan',
                        onPressed: () => context.push('/bills/calendar'),
                        icon: Icons.calendar_month_rounded,
                      ),
                      const SizedBox(width: 8),
                      AppGlassIconButton(
                        tooltip: 'Tambah tagihan',
                        onPressed: () => context.push('/bills/add'),
                        icon: Icons.add_rounded,
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: BillsSummaryCard(
                  unpaidTotal: state.unpaidTotal(now),
                  paidCount: state.paidCount(now),
                  overdueCount: state.overdueCount(now),
                ),
              ),
              const SizedBox(height: 14),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: AppSegmentedControl<BillsFilter>(
                  selectedValue: state.filter,
                  onChanged: controller.selectFilter,
                  items: const [
                    AppSegmentedControlItem(
                      value: BillsFilter.all,
                      label: 'Semua',
                    ),
                    AppSegmentedControlItem(
                      value: BillsFilter.unpaid,
                      label: 'Aktif',
                    ),
                    AppSegmentedControlItem(
                      value: BillsFilter.paid,
                      label: 'Lunas',
                    ),
                    AppSegmentedControlItem(
                      value: BillsFilter.overdue,
                      label: 'Telat',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Expanded(
                child: AppClippedSheet(
                  child: _BillsBody(
                    state: state,
                    now: now,
                    onRetry: controller.load,
                    onRefresh: controller.load,
                    onBillTap: (id) => context.push(
                      '/bills/detail',
                      extra: id,
                    ),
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

class _BillsBody extends StatelessWidget {
  const _BillsBody({
    required this.state,
    required this.now,
    required this.onRetry,
    required this.onRefresh,
    required this.onBillTap,
  });

  final BillsState state;
  final DateTime now;
  final VoidCallback onRetry;
  final Future<void> Function() onRefresh;
  final ValueChanged<String> onBillTap;

  @override
  Widget build(BuildContext context) {
    switch (state.status) {
      case BillsStatus.loading:
        return const BillsLoadingState();
      case BillsStatus.empty:
        return const BillsEmptyState();
      case BillsStatus.error:
        return BillsErrorState(
          message: state.errorMessage ?? 'Gagal memuat tagihan.',
          onRetry: onRetry,
        );
      case BillsStatus.data:
        final bills = state.visibleBills(now);
        if (bills.isEmpty) return const BillsEmptyState(filtered: true);
        return RefreshIndicator(
          onRefresh: onRefresh,
          color: AppColors.primary,
          child: ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 28, 20, 112),
            itemCount: bills.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final bill = bills[index];
              return BillCard(
                bill: bill,
                now: now,
                onTap: () => onBillTap(bill.id),
              );
            },
          ),
        );
    }
  }
}
