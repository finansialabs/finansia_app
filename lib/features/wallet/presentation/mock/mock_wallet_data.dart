import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/models/wallet_data.dart';
import '../../data/models/wallet_mutation_data.dart';

const List<WalletData> mockWallets = [
  WalletData(
    id: 'cash-main',
    name: 'Dompet Utama',
    balance: 2450000,
    type: WalletType.cash,
    accountNumber: 'Cash',
    note: 'Uang tunai untuk kebutuhan harian.',
    color: AppColors.primary,
    icon: Icons.account_balance_wallet_rounded,
  ),
  WalletData(
    id: 'bank-bca',
    name: 'BCA Tahapan',
    balance: 15000000,
    type: WalletType.bank,
    accountNumber: '1234568821',
    institution: 'BCA',
    logoAsset: 'assets/images/logos/Bank/Bank_BCA.svg',
    note: 'Rekening utama untuk menerima gaji.',
    color: Color(0xFF0060AF),
    icon: Icons.account_balance_rounded,
  ),
  WalletData(
    id: 'ewallet-gopay',
    name: 'GoPay',
    balance: 450000,
    type: WalletType.eWallet,
    accountNumber: '081234567890',
    institution: 'GoPay',
    logoAsset: 'assets/images/logos/Ewallet/Ewallet_Gopay.svg',
    note: 'Pembayaran transportasi dan kebutuhan digital.',
    color: Color(0xFF008AAA),
    icon: Icons.phone_android_rounded,
  ),
  WalletData(
    id: 'credit-mandiri',
    name: 'Mandiri Visa',
    balance: -3200000,
    type: WalletType.creditCard,
    accountNumber: '4612345678901048',
    institution: 'Bank Mandiri',
    logoAsset: 'assets/images/logos/Bank/Bank_Mandiri.svg',
    note: 'Tagihan berjalan kartu kredit.',
    color: Color(0xFF003D79),
    icon: Icons.credit_card_rounded,
  ),
];

List<WalletMutationData> mockWalletMutations(String walletId) {
  const expenseTitles = [
    ('Makan Siang', 'Makanan & Minuman', Icons.restaurant_rounded, 45000.0),
    (
      'Belanja Bulanan',
      'Kebutuhan Pokok',
      Icons.shopping_cart_rounded,
      325000.0
    ),
    ('Transportasi', 'Transportasi', Icons.directions_car_rounded, 85000.0),
    ('Tagihan Internet', 'Tagihan', Icons.wifi_rounded, 425000.0),
  ];
  const incomeTitles = [
    ('Gaji Bulanan', 'Pendapatan', Icons.work_rounded, 8000000.0),
    ('Pengembalian Dana', 'Refund', Icons.replay_rounded, 175000.0),
  ];

  return List<WalletMutationData>.generate(48, (index) {
    final isIncome = index % 6 == 0;
    final source = isIncome
        ? incomeTitles[(index ~/ 6) % incomeTitles.length]
        : expenseTitles[index % expenseTitles.length];

    return WalletMutationData(
      id: '$walletId-mutation-$index',
      walletId: walletId,
      title: source.$1,
      category: source.$2,
      amount: source.$4 + ((index % 4) * 10000),
      isIncome: isIncome,
      date: DateTime(2026, 7, 27).subtract(Duration(days: index)),
      icon: source.$3,
    );
  });
}
