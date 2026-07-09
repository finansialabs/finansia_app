import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../widgets/header_balance_card.dart';
import '../widgets/quick_action_grid.dart';
import '../widgets/promo_carousel.dart';
import '../widgets/recent_transactions.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HeaderBalanceCard(),
            SizedBox(height: 24),
            QuickActionGrid(),
            SizedBox(height: 24),
            PromoCarousel(),
            SizedBox(height: 32),
            RecentTransactions(),
          ],
        ),
      ),
    );
  }
}
