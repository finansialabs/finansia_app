import 'package:flutter/material.dart';

enum WalletType { cash, bank, eWallet, creditCard }

extension WalletTypeLabel on WalletType {
  String get label {
    switch (this) {
      case WalletType.cash:
        return 'Uang Tunai';
      case WalletType.bank:
        return 'Rekening Bank';
      case WalletType.eWallet:
        return 'E-Wallet';
      case WalletType.creditCard:
        return 'Kartu Kredit';
    }
  }

  String get shortLabel {
    switch (this) {
      case WalletType.cash:
        return 'Cash';
      case WalletType.bank:
        return 'Bank';
      case WalletType.eWallet:
        return 'E-Wallet';
      case WalletType.creditCard:
        return 'Kartu Kredit';
    }
  }
}

class WalletData {
  final String id;
  final String name;
  final double balance;
  final WalletType type;
  final String accountNumber;
  final String institution;
  final String note;
  final String? logoAsset;
  final Color color;
  final IconData icon;

  const WalletData({
    required this.id,
    required this.name,
    required this.balance,
    required this.type,
    required this.accountNumber,
    this.institution = '',
    this.note = '',
    this.logoAsset,
    required this.color,
    required this.icon,
  });

  bool get isCreditCard => type == WalletType.creditCard;

  WalletData copyWith({
    String? id,
    String? name,
    double? balance,
    WalletType? type,
    String? accountNumber,
    String? institution,
    String? note,
    String? logoAsset,
    Color? color,
    IconData? icon,
  }) {
    return WalletData(
      id: id ?? this.id,
      name: name ?? this.name,
      balance: balance ?? this.balance,
      type: type ?? this.type,
      accountNumber: accountNumber ?? this.accountNumber,
      institution: institution ?? this.institution,
      note: note ?? this.note,
      logoAsset: logoAsset ?? this.logoAsset,
      color: color ?? this.color,
      icon: icon ?? this.icon,
    );
  }
}
