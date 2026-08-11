import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/presentation/widgets/app_clipped_sheet.dart';
import '../../../../shared/presentation/widgets/app_glass_icon_button.dart';
import '../../../../shared/presentation/widgets/app_main_page_header.dart';
import '../../../../shared/presentation/widgets/app_segmented_control.dart';
import '../providers/debt_controller.dart';
import '../providers/debt_state.dart';
import '../widgets/debt_card.dart';
import '../widgets/debt_states.dart';
import '../widgets/debt_summary_card.dart';

class DebtListPage extends ConsumerWidget {
  const DebtListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(debtControllerProvider);
    final controller = ref.read(debtControllerProvider.notifier);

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
                title: 'Utang',
                detailSideWidth: 88,
                action: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AppGlassIconButton(
                      tooltip: 'Tambah utang',
                      onPressed: () => context.push('/debt/add'),
                      icon: Icons.add_rounded,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: DebtSummaryCard(
                  totalDebt: state.totalDebt,
                  totalPaid: state.totalPaid,
                  overdueCount: state.overdueCount,
                ),
              ),
              const SizedBox(height: 14),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: AppSegmentedControl<DebtFilter>(
                  selectedValue: state.filter,
                  onChanged: controller.selectFilter,
                  items: const [
                    AppSegmentedControlItem(
                      value: DebtFilter.all,
                      label: 'Semua',
                    ),
                    AppSegmentedControlItem(
                      value: DebtFilter.active,
                      label: 'Aktif',
                    ),
                    AppSegmentedControlItem(
                      value: DebtFilter.paid,
                      label: 'Lunas',
                    ),
                    AppSegmentedControlItem(
                      value: DebtFilter.overdue,
                      label: 'Telat',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Expanded(
                child: AppClippedSheet(
                  child: _DebtBody(
                    state: state,
                    onRetry: controller.load,
                    onRefresh: controller.load,
                    onDebtTap: (id) => context.push(
                      '/debt/detail',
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

class _DebtBody extends StatelessWidget {
  const _DebtBody({
    required this.state,
    required this.onRetry,
    required this.onRefresh,
    required this.onDebtTap,
  });

  final DebtState state;
  final VoidCallback onRetry;
  final Future<void> Function() onRefresh;
  final ValueChanged<String> onDebtTap;

  @override
  Widget build(BuildContext context) {
    switch (state.status) {
      case DebtStatusUI.initial:
      case DebtStatusUI.loading:
        return const DebtLoadingState();
      case DebtStatusUI.empty:
        return const DebtEmptyState();
      case DebtStatusUI.error:
        return DebtErrorState(
          message: state.errorMessage ?? 'Gagal memuat utang.',
          onRetry: onRetry,
        );
      case DebtStatusUI.data:
        final debts = state.visibleDebts;
        if (debts.isEmpty) return const DebtEmptyState(filtered: true);
        return RefreshIndicator(
          onRefresh: onRefresh,
          color: AppColors.primary,
          child: ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 28, 20, 112),
            itemCount: debts.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final debt = debts[index];
              return DebtCard(
                debt: debt,
                onTap: () => onDebtTap(debt.id),
              );
            },
          ),
        );
    }
  }
}
