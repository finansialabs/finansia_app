import 'package:flutter/material.dart';

enum QuickActionType {
  income,
  expense,
  transfer,
  wallet,
  kpr,
  bill,
  report,
  planning,
  scanner,
  debt,
  others
}

class QuickActionModel {
  final QuickActionType type;
  final IconData icon;
  final String label;
  final Color color;

  const QuickActionModel({
    required this.type,
    required this.icon,
    required this.label,
    required this.color,
  });
}
