import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/presentation/widgets/app_back_button.dart';
import '../../../../shared/presentation/widgets/app_segmented_control.dart';
import '../widgets/expense_form.dart';
import '../widgets/income_form.dart';
import '../widgets/transfer_form.dart';

class TransactionPage extends StatefulWidget {
  const TransactionPage({super.key});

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

  @override
  void dispose() {
    _tabController.removeListener(_syncSelectedTab);
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool canPop = ModalRoute.of(context)?.canPop ?? false;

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
              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 8),
                child: Row(
                  children: [
                    if (canPop) ...[
                      const AppBackButton(light: true),
                      const SizedBox(width: 16),
                    ],
                    const Expanded(
                      child: Text(
                        'Catat Transaksi',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.glassWhite,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    if (canPop) const SizedBox(width: 56),
                  ],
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
                child: TabBarView(
                  controller: _tabController,
                  children: const [
                    ExpenseForm(),
                    IncomeForm(),
                    TransferForm(),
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
