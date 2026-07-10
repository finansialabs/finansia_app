import 'package:flutter/material.dart';

class SavingPlanData {
  final String id;
  final String title;
  final IconData icon;
  final Color color;
  final double targetAmount;
  final double currentAmount;
  final DateTime deadline;

  const SavingPlanData({
    required this.id,
    required this.title,
    required this.icon,
    required this.color,
    required this.targetAmount,
    required this.currentAmount,
    required this.deadline,
  });
}
