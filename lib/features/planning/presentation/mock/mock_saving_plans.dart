import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/models/saving_plan_data.dart';

List<SavingPlanData> mockSavingPlans() {
  return [
    SavingPlanData(
      id: '1',
      title: 'Dana Darurat',
      icon: Icons.shield_rounded,
      color: AppColors.info,
      targetAmount: 20000000,
      currentAmount: 8500000,
      deadline: DateTime.now().add(const Duration(days: 120)),
    ),
    SavingPlanData(
      id: '2',
      title: 'Liburan ke Jepang',
      icon: Icons.flight_takeoff_rounded,
      color: AppColors.purple,
      targetAmount: 15000000,
      currentAmount: 2000000,
      deadline: DateTime.now().add(const Duration(days: 300)),
    ),
    SavingPlanData(
      id: '3',
      title: 'MacBook Pro M3',
      icon: Icons.laptop_mac_rounded,
      color: AppColors.warning,
      targetAmount: 32000000,
      currentAmount: 32000000,
      deadline: DateTime.now().subtract(const Duration(days: 2)),
    ),
  ];
}
