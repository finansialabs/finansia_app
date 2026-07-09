import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../widgets/expense_form.dart';
import '../widgets/income_form.dart'; // ✅ IMPORT TAMBAHAN

class TransactionPage extends StatelessWidget {
  const TransactionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      initialIndex: 0,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          title: const Text(
            'Catat Transaksi',
            style: TextStyle(
                color: AppColors.neutral900,
                fontSize: 18,
                fontWeight: FontWeight.bold),
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(60),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.neutral100,
                borderRadius: BorderRadius.circular(30),
              ),
              child: TabBar(
                indicatorSize: TabBarIndicatorSize.tab,
                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: AppColors.primary,
                  boxShadow: [
                    BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 4)),
                  ],
                ),
                labelColor: Colors.white,
                unselectedLabelColor: AppColors.textSecondary,
                labelStyle:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                unselectedLabelStyle:
                    const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                dividerColor: Colors.transparent,
                tabs: const [
                  Tab(text: 'Pengeluaran'),
                  Tab(text: 'Pemasukan'),
                  Tab(text: 'Transfer'),
                ],
              ),
            ),
          ),
        ),
        body: const TabBarView(
          children: [
            ExpenseForm(),
            IncomeForm(), // ✅ MEMANGGIL WIDGET FORM PEMASUKAN YANG BARU DIBUAT
            Center(
                child: Text("Form Transfer (Segera Hadir)",
                    style: TextStyle(color: AppColors.textSecondary))),
          ],
        ),
      ),
    );
  }
}
