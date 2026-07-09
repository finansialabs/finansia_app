import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class RecentTransactions extends StatelessWidget {
  const RecentTransactions({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Transaksi Terakhir",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.neutral900),
              ),
              TextButton(
                onPressed: () {},
                child: const Text("Lihat Semua",
                    style: TextStyle(fontWeight: FontWeight.w600)),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildTransactionItem(
              title: "Makan Siang",
              category: "Makanan & Minuman",
              amount: "- Rp 45.000",
              isIncome: false,
              icon: Icons.restaurant_rounded),
          _buildTransactionItem(
              title: "Gaji Bulanan",
              category: "Pendapatan",
              amount: "+ Rp 8.000.000",
              isIncome: true,
              icon: Icons.work_rounded),
          _buildTransactionItem(
              title: "Netflix",
              category: "Hiburan",
              amount: "- Rp 153.000",
              isIncome: false,
              icon: Icons.movie_rounded),
          _buildTransactionItem(
              title: "Beli Kopi",
              category: "Makanan & Minuman",
              amount: "- Rp 25.000",
              isIncome: false,
              icon: Icons.local_cafe_rounded),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildTransactionItem({
    required String title,
    required String category,
    required String amount,
    required bool isIncome,
    required IconData icon,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.neutral200),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
                color: AppColors.neutral100,
                borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: AppColors.neutral700),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: AppColors.neutral900)),
                const SizedBox(height: 4),
                Text(category,
                    style: const TextStyle(
                        color: AppColors.textSecondary, fontSize: 12)),
              ],
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: isIncome ? Colors.green : AppColors.neutral900,
            ),
          ),
        ],
      ),
    );
  }
}
