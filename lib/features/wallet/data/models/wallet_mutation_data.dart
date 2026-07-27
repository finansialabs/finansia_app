import 'package:flutter/material.dart';

class WalletMutationData {
  const WalletMutationData({
    required this.id,
    required this.walletId,
    required this.title,
    required this.category,
    required this.amount,
    required this.isIncome,
    required this.date,
    required this.icon,
  });

  final String id;
  final String walletId;
  final String title;
  final String category;
  final double amount;
  final bool isIncome;
  final DateTime date;
  final IconData icon;
}
