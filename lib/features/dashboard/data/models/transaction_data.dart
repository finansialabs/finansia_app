import 'package:flutter/material.dart';

class TransactionData {
  final String title;
  final String category;
  final double amount;
  final bool isIncome;
  final IconData icon;
  final DateTime date;

  const TransactionData({
    required this.title,
    required this.category,
    required this.amount,
    required this.isIncome,
    required this.icon,
    required this.date,
  });
}
