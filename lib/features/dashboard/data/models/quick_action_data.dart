import 'package:flutter/material.dart';

class QuickActionData {
  final String id;
  final IconData icon;
  final String label;
  final Color color;

  const QuickActionData({
    required this.id,
    required this.icon,
    required this.label,
    required this.color,
  });
}
