import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/presentation/widgets/app_back_button.dart';
import '../../data/models/saving_plan_data.dart';
import '../mock/mock_saving_plans.dart';
import '../widgets/saving_target_card.dart';

class PlanningPage extends StatelessWidget {
  const PlanningPage({super.key});

  static final List<SavingPlanData> _mockPlans = mockSavingPlans();

  @override
  Widget build(BuildContext context) {
    final bool canPop = ModalRoute.of(context)?.canPop ?? false;
    return Scaffold(
      backgroundColor: AppColors.transparent,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: canPop ? const AppBackButton() : null,
        title: const Text(
          'Perencanaan',
          style: TextStyle(
            color: AppColors.neutral900,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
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
          // TODO(Fase 3A): Navigasi ke form tambah target tabungan.
        },
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add_rounded, color: AppColors.glassWhite),
      ),
    );
  }
}
