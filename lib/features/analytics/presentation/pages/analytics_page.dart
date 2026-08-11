import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/design_system/app_navigation_metrics.dart';
import '../../../../shared/presentation/widgets/app_balance_hero_card.dart';
import '../../../../shared/presentation/widgets/app_date_picker.dart';
import '../../../../shared/presentation/widgets/app_main_page_header.dart';
import '../../../../shared/utils/currency_formatter.dart';
import '../../domain/entities/analytics_export_request.dart';
import '../../domain/entities/analytics_narrative.dart';
import '../../domain/entities/analytics_report.dart';
import '../analytics_presenter.dart';
import '../providers/analytics_controller.dart';
import '../providers/analytics_state.dart';
import '../widgets/analytics_cards.dart';
import '../widgets/analytics_charts.dart';
import '../widgets/analytics_export_menu_button.dart';
import '../widgets/analytics_filter_bar.dart';
import '../widgets/analytics_states.dart';

class AnalyticsPage extends ConsumerStatefulWidget {
  const AnalyticsPage({
    this.isBottomNavigationActive = false,
    super.key,
  });

  final bool isBottomNavigationActive;

  @override
  ConsumerState<AnalyticsPage> createState() => _AnalyticsPageState();
}

class _AnalyticsPageState extends ConsumerState<AnalyticsPage> {
  bool _isAmountVisible = true;

  Future<void> _selectDateRange() async {
    final filter = ref.read(analyticsControllerProvider).filter;
    final range = await showAppDateRangePicker(
      context: context,
      initialDateRange: filter.hasCustomRange
          ? DateTimeRange(start: filter.startDate!, end: filter.endDate!)
          : null,
      lastDate: DateTime.now(),
    );

    if (!mounted || range == null) return;
    await ref
        .read(analyticsControllerProvider.notifier)
        .selectDateRange(range.start, range.end);
  }

  void _openExportPreview(AnalyticsExportFormat format) {
    final state = ref.read(analyticsControllerProvider);
    final report = state.report;
    final narrative = state.narrative;
    if (report == null || narrative == null) return;

    context.push(
      '/analytics/export',
      extra: AnalyticsExportRequest(
        format: format,
        filter: state.filter,
        report: report,
        narrative: narrative,
      ),
    );
  }

  void _openExpenseCategory(AnalyticsBreakdown item) {
    final query = Uri.encodeQueryComponent(item.label);
    context.push('/transactions/history?type=expense&query=$query');
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(analyticsControllerProvider);
    final controller = ref.read(analyticsControllerProvider.notifier);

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
              if (widget.isBottomNavigationActive)
                AppMainPageHeader(
                  title: 'Laporan',
                  action: AnalyticsExportMenuButton(
                    onSelected: _openExportPreview,
                    enabled: state.status == AnalyticsStatus.data,
                  ),
                )
              else
                AppMainPageHeader.detail(
                  title: 'Laporan',
                  action: AnalyticsExportMenuButton(
                    onSelected: _openExportPreview,
                    enabled: state.status == AnalyticsStatus.data,
                  ),
                ),
              Expanded(
                child: Padding(
                  key: const ValueKey(
                    'analytics-bottom-navigation-clearance',
                  ),
                  padding: EdgeInsets.only(
                    bottom: widget.isBottomNavigationActive
                        ? AppNavigationMetrics.bottomViewportInset
                        : 0,
                  ),
                  child: ClipRect(
                    key: const ValueKey('analytics-content-clip'),
                    child: ListView(
                      padding: EdgeInsets.fromLTRB(
                        20,
                        8,
                        20,
                        widget.isBottomNavigationActive
                            ? AppNavigationMetrics.contentEndPadding
                            : 32,
                      ),
                      children: [
                        AnalyticsFilterBar(
                          filter: state.filter,
                          onPeriodChanged: controller.selectPeriod,
                          onDateRangeTap: _selectDateRange,
                          onClearDateRange: controller.clearDateRange,
                        ),
                        const SizedBox(height: 18),
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 220),
                          switchInCurve: Curves.easeOut,
                          switchOutCurve: Curves.easeIn,
                          child: _buildContent(state, controller),
                        ),
                      ],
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

  Widget _buildContent(AnalyticsState state, AnalyticsController controller) {
    switch (state.status) {
      case AnalyticsStatus.loading:
        return const AnalyticsLoadingContent(
          key: ValueKey('analytics-loading'),
        );
      case AnalyticsStatus.empty:
        return const AnalyticsEmptyState(key: ValueKey('analytics-empty'));
      case AnalyticsStatus.error:
        return AnalyticsErrorState(
          key: const ValueKey('analytics-error'),
          message: state.errorMessage ?? 'Laporan tidak dapat dimuat.',
          onRetry: controller.load,
        );
      case AnalyticsStatus.data:
        final report = state.report;
        final narrative = state.narrative;
        if (report == null || narrative == null) {
          return AnalyticsErrorState(
            key: const ValueKey('analytics-invalid'),
            message: 'Data laporan tidak lengkap.',
            onRetry: controller.load,
          );
        }
        return _AnalyticsDataContent(
          key: ValueKey(state.filter.displayLabel),
          report: report,
          periodLabel: state.filter.displayLabel,
          isAmountVisible: _isAmountVisible,
          onVisibilityToggle: () {
            setState(() => _isAmountVisible = !_isAmountVisible);
          },
          narrative: narrative,
          onExpenseCategorySelected: _openExpenseCategory,
        );
    }
  }
}

class _AnalyticsDataContent extends StatelessWidget {
  const _AnalyticsDataContent({
    required this.report,
    required this.periodLabel,
    required this.isAmountVisible,
    required this.onVisibilityToggle,
    required this.narrative,
    required this.onExpenseCategorySelected,
    super.key,
  });

  final AnalyticsReport report;
  final String periodLabel;
  final bool isAmountVisible;
  final VoidCallback onVisibilityToggle;
  final AnalyticsNarrative narrative;
  final ValueChanged<AnalyticsBreakdown> onExpenseCategorySelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppBalanceHeroCard(
          label: 'Selisih $periodLabel',
          amount: CurrencyFormatter.rupiah(report.netCashflow.abs()),
          isAmountVisible: isAmountVisible,
          onVisibilityToggle: onVisibilityToggle,
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: AnalyticsSummaryCard(
                title: 'Pemasukan',
                value: report.income,
                icon: Icons.arrow_downward_rounded,
                color: AppColors.success,
                isAmountVisible: isAmountVisible,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AnalyticsSummaryCard(
                title: 'Pengeluaran',
                value: report.expense,
                icon: Icons.arrow_upward_rounded,
                color: AppColors.error,
                isAmountVisible: isAmountVisible,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        AnalyticsSectionCard(
          title: 'Rekomendasi Finansia',
          subtitle: 'Analisis Lokal',
          child: AnalyticsNarrativePanel(narrative: narrative),
        ),
        const SizedBox(height: 16),
        AnalyticsSectionCard(
          title: 'Tren Keuangan',
          subtitle: periodLabel,
          child: AnalyticsFinancialTrendChart(points: report.trend),
        ),
        const SizedBox(height: 16),
        AnalyticsSectionCard(
          title: 'Kategori Pengeluaran',
          subtitle: periodLabel,
          child: AnalyticsExpenseCategoryChart(
            items: report.expenseCategories,
            onSelected: onExpenseCategorySelected,
          ),
        ),
        const SizedBox(height: 16),
        AnalyticsSectionCard(
          title: 'Sumber Pemasukan',
          subtitle: periodLabel,
          child: AnalyticsBreakdownList(items: report.incomeSources),
        ),
      ],
    );
  }
}
