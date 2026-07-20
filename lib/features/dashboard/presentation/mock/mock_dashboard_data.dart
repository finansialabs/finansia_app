import 'package:flutter/material.dart';

import '../../data/models/dashboard_balance_data.dart';
import '../../data/models/transaction_data.dart';

// Mock data untuk kebutuhan UI Dashboard.

const mockDashboardBalance = DashboardBalanceData(
  totalBalance: 34785900.0,
  totalIncome: 8500000.0,
  totalExpense: 3210000.0,
);

const List<String> mockPromoBanners = [
  'assets/images/banners/banner_ai_scanner.png',
  'assets/images/banners/banner_planning.png',
  'assets/images/banners/banner_ads.png',
  'assets/images/banners/banner_notifications.png',
  'assets/images/banners/banner_premium.png',
];

final List<TransactionData> mockTransactions = [
  TransactionData(
    title: 'Makan Siang',
    category: 'Makanan & Minuman',
    amount: 45000,
    isIncome: false,
    icon: Icons.restaurant_rounded,
    date: DateTime(2026, 7, 20, 13, 0), // Hari ini 13:00
  ),
  TransactionData(
    title: 'Gaji Bulanan',
    category: 'Pendapatan',
    amount: 8000000,
    isIncome: true,
    icon: Icons.work_rounded,
    date: DateTime(2026, 7, 5, 14, 0), // 5 Juli 2026 14:00
  ),
  TransactionData(
    title: 'Topup GoPay',
    category: 'Transportasi',
    amount: 150000,
    isIncome: false,
    icon: Icons.directions_car_rounded,
    date: DateTime(2026, 7, 18, 9, 30), // 18 Juli 2026 09:30
  ),
  TransactionData(
    title: 'Belanja Bulanan',
    category: 'Kebutuhan Pokok',
    amount: 1250000,
    isIncome: false,
    icon: Icons.shopping_cart_rounded,
    date: DateTime(2026, 7, 15, 16, 45), // 15 Juli 2026 16:45
  ),
];
