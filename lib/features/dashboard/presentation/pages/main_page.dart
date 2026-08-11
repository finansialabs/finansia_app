import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lottie/lottie.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/design_system/app_navigation_metrics.dart';
import '../../../analytics/presentation/pages/analytics_page.dart';
import '../../../bills/presentation/pages/bills_list_page.dart';
import '../../../transaction/presentation/pages/transaction_page.dart';
import '../../../wallet/presentation/pages/wallet_page.dart';
import '../widgets/smart_ai_bottom_sheet.dart';
import 'dashboard_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const DashboardPage(),
    const TransactionPage(isBottomNavigationActive: true),
    const BillsListPage(),
    const AnalyticsPage(isBottomNavigationActive: true),
    const WalletPage(isBottomNavigationActive: true),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _openSmartAISheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.background,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      builder: (context) => const SmartAIBottomSheet(),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required int index,
  }) {
    final isSelected = _selectedIndex == index;

    return InkWell(
      onTap: () => _onItemTapped(index),
      highlightColor: AppColors.transparent,
      splashColor: AppColors.transparent,
      child: SizedBox(
        width: 60,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected ? AppColors.primary : AppColors.neutral400,
              size: 24,
            ),
            const SizedBox(height: 4),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                label,
                maxLines: 1,
                style: TextStyle(
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                  fontSize: 11,
                  color: isSelected ? AppColors.primary : AppColors.neutral400,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: AppColors.transparent,
        statusBarIconBrightness:
            _selectedIndex == 0 ? Brightness.light : Brightness.dark,
        systemNavigationBarColor: AppColors.background,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        extendBody: true,
        backgroundColor: AppColors.transparent,
        body: IndexedStack(
          index: _selectedIndex,
          children: _pages,
        ),
        bottomNavigationBar: SizedBox(
          height: AppNavigationMetrics.bottomBarHeight + bottomInset,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.bottomCenter,
            children: [
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(32)),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.neutral900.withValues(alpha: 0.08),
                        blurRadius: 22,
                        offset: const Offset(0, -6),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                top: 0,
                height: AppNavigationMetrics.bottomBarHeight,
                child: ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(32)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildNavItem(
                        icon: Icons.home_rounded,
                        label: 'Beranda',
                        index: 0,
                      ),
                      _buildNavItem(
                        icon: Icons.history_rounded,
                        label: 'Transaksi',
                        index: 1,
                      ),
                      const SizedBox(width: 72),
                      _buildNavItem(
                        icon: Icons.receipt_long_rounded,
                        label: 'Tagihan',
                        index: 2,
                      ),
                      _buildNavItem(
                        icon: Icons.analytics_rounded,
                        label: 'Laporan',
                        index: 3,
                      ),
                      _buildNavItem(
                        icon: Icons.account_balance_wallet_rounded,
                        label: 'Dompet',
                        index: 4,
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: -AppNavigationMetrics.floatingActionProtrusion,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    InkWell(
                      onTap: _openSmartAISheet,
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        width: AppNavigationMetrics.floatingActionSize,
                        height: AppNavigationMetrics.floatingActionSize,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.neutral900.withValues(
                                alpha: 0.12,
                              ),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: Lottie.asset(
                            'assets/lotties/ai_scan_anim_white.json',
                            fit: BoxFit.contain,
                            repeat: true,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'AI Scan',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        color: AppColors.primary,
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
