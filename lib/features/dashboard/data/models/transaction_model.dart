import 'package:flutter/material.dart';

class TransactionModel {
  final String title;
  final String category;
  final double amount;
  final bool isIncome;
  final IconData icon;

  const TransactionModel({
    required this.title,
    required this.category,
    required this.amount,
    required this.isIncome,
    required this.icon,
  });
}
