import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/models/saving_plan_data.dart';
import '../widgets/saving_target_card.dart';

// ✅ MOCK DATA DIKELUARKAN DARI BUILD() AGAR TIDAK RE-ALLOCATION
final List<SavingPlanData> _mockPlans = [
  SavingPlanData(
      id: '1',
      title: 'Dana Darurat',
      icon: Icons.shield_rounded,
      color: Colors.blueAccent,
      targetAmount: 20000000,
      currentAmount: 8500000,
      deadline: DateTime.now().add(const Duration(days: 120))),
  SavingPlanData(
      id: '2',
      title: 'Liburan ke Jepang',
      icon: Icons.flight_takeoff_rounded,
      color: Colors.purpleAccent,
      targetAmount: 15000000,
      currentAmount: 2000000,
      deadline: DateTime.now().add(const Duration(days: 300))),
  SavingPlanData(
      id: '3',
      title: 'MacBook Pro M3',
      icon: Icons.laptop_mac_rounded,
      color: Colors.orangeAccent,
      targetAmount: 32000000,
      currentAmount: 32000000,
      deadline: DateTime.now().subtract(const Duration(days: 2))),
];

class PlanningPage extends StatelessWidget {
  const PlanningPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text('Perencanaan',
            style: TextStyle(
                color: AppColors.neutral900,
                fontSize: 18,
                fontWeight: FontWeight.bold)),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(24),
        itemCount: _mockPlans.length,
        itemBuilder: (context, index) {
          final plan = _mockPlans[index];
          return SavingTargetCard(
            title: plan.title,
            icon: plan.icon,
            color: plan.color,
            targetAmount: plan.targetAmount,
            currentAmount: plan.currentAmount,
            deadline: plan.deadline,
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO(Module 8): Tambah Target Tabungan
        },
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add_rounded, color: Colors.white),
      ),
    );
  }
}
