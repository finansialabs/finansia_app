import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/presentation/widgets/app_back_button.dart';
import '../../data/models/wallet_data.dart';
import '../widgets/wallet_card.dart';

class WalletPage extends StatelessWidget {
  const WalletPage({super.key});

  /// Mock data wallet - dipindahkan keluar dari build() sesuai ADR
  static const List<WalletData> _wallets = [
    WalletData(
      id: '1',
      name: 'Dompet Utama',
      balance: 2450000,
      type: 'Uang Tunai',
      accountNumber: '**** ****',
      color: AppColors.primary,
      icon: Icons.account_balance_wallet_rounded,
    ),
    WalletData(
      id: '2',
      name: 'BCA Tahapan',
      balance: 15000000,
      type: 'Rekening Bank',
      accountNumber: '**** 8821',
      color: AppColors.info,
      icon: Icons.account_balance_rounded,
    ),
    WalletData(
      id: '3',
      name: 'GoPay',
      balance: 450000,
      type: 'E-Wallet',
      accountNumber: '0812 **** ****',
      color: AppColors.teal,
      icon: Icons.phone_android_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final bool canPop = ModalRoute.of(context)?.canPop ?? false;

    return Scaffold(
      backgroundColor: AppColors.transparent,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: canPop ? const AppBackButton() : null,
        title: const Text(
          'Daftar Dompet',
          style: TextStyle(
            color: AppColors.neutral900,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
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
        icon: const Icon(Icons.add_rounded, color: AppColors.glassWhite),
        label: const Text(
          'Tambah Dompet',
          style: TextStyle(
            color: AppColors.glassWhite,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
