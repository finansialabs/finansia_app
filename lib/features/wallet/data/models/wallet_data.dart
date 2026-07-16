import 'package:flutter/material.dart';

class WalletData {
  final String id;
  final String name;
  final double balance; // Menggunakan double untuk type safety
  final String type;
  final String accountNumber;
  final Color color;
  final IconData icon;

  const WalletData({
    required this.id,
    required this.name,
    required this.balance,
    required this.type,
    required this.accountNumber,
    required this.color,
    required this.icon,
  });
}
