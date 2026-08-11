import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/design_system/app_navigation_metrics.dart';
import '../../../../shared/presentation/widgets/app_glass_icon_button.dart';
import '../../../../shared/presentation/widgets/app_main_page_header.dart';
import '../../../../shared/presentation/widgets/app_segmented_control.dart';
import '../widgets/expense_form.dart';
import '../widgets/income_form.dart';
import '../widgets/transfer_form.dart';

class TransactionPage extends StatefulWidget {
  const TransactionPage({
    this.isBottomNavigationActive = false,
    super.key,
  });

  final bool isBottomNavigationActive;

  @override
  State<TransactionPage> createState() => _TransactionPageState();
}

class _TransactionPageState extends State<TransactionPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  int _selectedTabIndex = 0;

  static const List<AppSegmentedControlItem<int>> _tabItems = [
    AppSegmentedControlItem(value: 0, label: 'Pengeluaran'),
    AppSegmentedControlItem(value: 1, label: 'Pemasukan'),
    AppSegmentedControlItem(value: 2, label: 'Transfer'),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabItems.length, vsync: this);
    _tabController.addListener(_syncSelectedTab);
  }

  void _syncSelectedTab() {
    final nextIndex = _tabController.index;
    if (_selectedTabIndex == nextIndex) {
      return;
    }

    setState(() {
      _selectedTabIndex = nextIndex;
    });
  }

  void _handleSegmentChanged(int index) {
    if (_selectedTabIndex == index) {
      return;
    }

    setState(() {
      _selectedTabIndex = index;
    });
    _tabController.animateTo(index);
  }

  void _showTransactionHistory() {
    context.push('/transactions/history');
  }

  @override
  void dispose() {
    _tabController.removeListener(_syncSelectedTab);
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                  title: 'Transaksi',
                  action: AppGlassIconButton(
                    tooltip: 'Riwayat transaksi',
                    onPressed: _showTransactionHistory,
                    icon: Icons.history_rounded,
                  ),
                )
              else
                AppMainPageHeader.detail(
                  title: 'Transaksi',
                  action: AppGlassIconButton(
                    tooltip: 'Riwayat transaksi',
                    onPressed: _showTransactionHistory,
                    icon: Icons.history_rounded,
                  ),
                ),

              // Shared Analytics-style 3-in-1 control with sliding indicator.
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                child: AppSegmentedControl<int>(
                  items: _tabItems,
                  selectedValue: _selectedTabIndex,
                  onChanged: _handleSegmentChanged,
                ),
              ),

              // Tab content
              Expanded(
                child: Stack(
                  children: [
                    if (widget.isBottomNavigationActive)
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        height: AppNavigationMetrics.bottomViewportInset,
                        child: ColoredBox(
                          color: AppColors.background.withValues(alpha: 0.97),
                        ),
                      ),
                    Padding(
                      key: const ValueKey(
                        'transaction-bottom-navigation-clearance',
                      ),
                      padding: EdgeInsets.only(
                        bottom: widget.isBottomNavigationActive
                            ? AppNavigationMetrics.bottomViewportInset
                            : 0,
                      ),
                      child: ClipRect(
                        key: const ValueKey('transaction-content-clip'),
                        child: TabBarView(
                          controller: _tabController,
                          children: [
                            ExpenseForm(
                              bottomContentPadding:
                                  widget.isBottomNavigationActive
                                      ? AppNavigationMetrics.contentEndPadding
                                      : 45,
                              buttonTopSpacing: 24,
                            ),
                            IncomeForm(
                              bottomContentPadding:
                                  widget.isBottomNavigationActive
                                      ? AppNavigationMetrics.contentEndPadding
                                      : 45,
                              buttonTopSpacing: 24,
                            ),
                            TransferForm(
                              bottomContentPadding:
                                  widget.isBottomNavigationActive
                                      ? AppNavigationMetrics.contentEndPadding
                                      : 45,
                              buttonTopSpacing: 24,
                            ),
                          ],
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
    );
  }
}
