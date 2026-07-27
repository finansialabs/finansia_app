import 'package:flutter/material.dart';

import '../../../../shared/presentation/widgets/app_balance_hero_card.dart';
import '../../../../shared/utils/currency_formatter.dart';
import '../mock/mock_dashboard_data.dart';

class HeaderBalanceCard extends StatefulWidget {
  const HeaderBalanceCard({super.key});

  @override
  State<HeaderBalanceCard> createState() => _HeaderBalanceCardState();
}

class _HeaderBalanceCardState extends State<HeaderBalanceCard> {
  bool _isBalanceVisible = true;

  void _toggleBalanceVisibility() {
    setState(() {
      _isBalanceVisible = !_isBalanceVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AppBalanceHeroCard(
      label: 'Total Saldo',
      amount: CurrencyFormatter.rupiah(mockDashboardBalance.totalBalance),
      isAmountVisible: _isBalanceVisible,
      onVisibilityToggle: _toggleBalanceVisibility,
    );
  }
}
