import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/models/wallet_data.dart';
import '../widgets/wallet_card.dart';

class WalletPage extends StatelessWidget {
  const WalletPage({super.key});

  final List<WalletData> _wallets = const [
    WalletData(
      id: '1',
      name: 'Dompet Utama',
      balance: 'Rp 2.450.000',
      type: 'Uang Tunai',
      accountNumber: '**** ****',
      color: AppColors.primary,
      icon: Icons.account_balance_wallet_rounded,
    ),
    WalletData(
      id: '2',
      name: 'BCA Tahapan',
      balance: 'Rp 15.000.000',
      type: 'Rekening Bank',
      accountNumber: '**** 8821',
      color: Colors.blueAccent,
      icon: Icons.account_balance_rounded,
    ),
    WalletData(
      id: '3',
      name: 'GoPay',
      balance: 'Rp 450.000',
      type: 'E-Wallet',
      accountNumber: '0812 **** ****',
      color: Colors.teal,
      icon: Icons.phone_android_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Daftar Dompet',
          style: TextStyle(
              color: AppColors.neutral900,
              fontSize: 18,
              fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(24),
        itemCount: _wallets.length,
        itemBuilder: (context, index) {
          return WalletCard(wallet: _wallets[index]);
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: const Text('Tambah Dompet',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
