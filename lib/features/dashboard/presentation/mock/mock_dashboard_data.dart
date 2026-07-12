import 'package:flutter/material.dart';
import '../../data/models/dashboard_balance_data.dart';
import '../../data/models/transaction_data.dart';

// ✅ MURNI DATA DUMMY UNTUK KEBUTUHAN UI

const mockDashboardBalance = DashboardBalanceData(
  totalBalance: 12500000.0,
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

const List<TransactionData> mockTransactions = [
  TransactionData(
      title: "Makan Siang",
      category: "Makanan & Minuman",
      amount: 45000,
      isIncome: false,
      icon: Icons.restaurant_rounded),
  TransactionData(
      title: "Gaji Bulanan",
      category: "Pendapatan",
      amount: 8000000,
      isIncome: true,
      icon: Icons.work_rounded),
  TransactionData(
      title: "Topup GoPay",
      category: "Transportasi",
      amount: 150000,
      isIncome: false,
      icon: Icons.directions_car_rounded),
  TransactionData(
      title: "Belanja Bulanan",
      category: "Kebutuhan Pokok",
      amount: 1250000,
      isIncome: false,
      icon: Icons.shopping_cart_rounded),
];
