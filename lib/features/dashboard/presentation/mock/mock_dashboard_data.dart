import 'package:flutter/material.dart';
import '../../data/models/dashboard_balance_model.dart';
import '../../data/models/transaction_model.dart';

// ✅ MURNI INSTANSIASI VARIABEL DATA (Definisi class dipisah ke Lapisan Data Layer)

const mockDashboardBalance = DashboardBalanceModel(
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

const List<TransactionModel> mockTransactions = [
  TransactionModel(
      title: "Makan Siang",
      category: "Makanan & Minuman",
      amount: 45000,
      isIncome: false,
      icon: Icons.restaurant_rounded),
  TransactionModel(
      title: "Gaji Bulanan",
      category: "Pendapatan",
      amount: 8000000,
      isIncome: true,
      icon: Icons.work_rounded),
  TransactionModel(
      title: "Topup GoPay",
      category: "Transportasi",
      amount: 150000,
      isIncome: false,
      icon: Icons.directions_car_rounded),
  TransactionModel(
      title: "Belanja Bulanan",
      category: "Kebutuhan Pokok",
      amount: 1250000,
      isIncome: false,
      icon: Icons.shopping_cart_rounded),
];
