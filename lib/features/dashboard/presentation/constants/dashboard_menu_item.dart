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
  profile,
  others
}

class DashboardMenuItem {
  final QuickActionType type;
  final IconData icon;
  final String label;
  final Color color;

  const DashboardMenuItem({
    required this.type,
    required this.icon,
    required this.label,
    required this.color,
  });
}
