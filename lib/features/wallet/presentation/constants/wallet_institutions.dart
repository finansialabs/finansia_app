import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/models/wallet_data.dart';

class WalletInstitutionOption {
  const WalletInstitutionOption({
    required this.name,
    required this.logoAsset,
  });

  final String name;
  final String logoAsset;

  Color get primaryColor => walletBrandColorForAsset(logoAsset);
}

class WalletAccountNumberRule {
  const WalletAccountNumberRule.exact(int digits)
      : minDigits = digits,
        maxDigits = digits;

  const WalletAccountNumberRule.range(this.minDigits, this.maxDigits);

  final int minDigits;
  final int maxDigits;

  bool get isExact => minDigits == maxDigits;

  bool accepts(String value) {
    return value.length >= minDigits && value.length <= maxDigits;
  }

  String get description =>
      isExact ? '$minDigits digit' : '$minDigits-$maxDigits digit';
}

const WalletAccountNumberRule _defaultBankAccountRule =
    WalletAccountNumberRule.range(10, 16);
const WalletAccountNumberRule _eWalletAccountRule =
    WalletAccountNumberRule.range(10, 12);
const WalletAccountNumberRule _creditCardNumberRule =
    WalletAccountNumberRule.exact(16);

const Map<String, WalletAccountNumberRule> _bankAccountRules = {
  'BCA': WalletAccountNumberRule.exact(10),
  'BCA Syariah': WalletAccountNumberRule.exact(10),
  'BNI': WalletAccountNumberRule.exact(10),
  'BRI': WalletAccountNumberRule.exact(15),
  'BSI': WalletAccountNumberRule.exact(10),
  'BTN': WalletAccountNumberRule.exact(16),
  'CIMB Niaga': WalletAccountNumberRule.exact(13),
  'Bank Danamon': WalletAccountNumberRule.exact(10),
  'Bank Jago': WalletAccountNumberRule.exact(12),
  'Jenius': WalletAccountNumberRule.exact(11),
  'Bank Mandiri': WalletAccountNumberRule.exact(13),
  'Mandiri Syariah': WalletAccountNumberRule.exact(10),
  'Bank Mega': WalletAccountNumberRule.exact(10),
  'Bank Mega Syariah': WalletAccountNumberRule.exact(10),
  'Bank Muamalat': WalletAccountNumberRule.exact(10),
  'OCBC': WalletAccountNumberRule.exact(12),
  'PermataBank': WalletAccountNumberRule.exact(10),
  'SeaBank': WalletAccountNumberRule.exact(12),
};

WalletAccountNumberRule walletAccountNumberRuleFor(
  WalletType type,
  WalletInstitutionOption? institution,
) {
  switch (type) {
    case WalletType.cash:
      return const WalletAccountNumberRule.exact(0);
    case WalletType.eWallet:
      return _eWalletAccountRule;
    case WalletType.creditCard:
      return _creditCardNumberRule;
    case WalletType.bank:
      return _bankAccountRules[institution?.name] ?? _defaultBankAccountRule;
  }
}

const List<WalletInstitutionOption> walletBankInstitutions = [
  WalletInstitutionOption(
    name: 'Bank Aceh',
    logoAsset: 'assets/images/logos/rendered/Bank_Aceh.png',
  ),
  WalletInstitutionOption(
    name: 'Bank Banten',
    logoAsset: 'assets/images/logos/rendered/Bank_Banten.png',
  ),
  WalletInstitutionOption(
    name: 'BCA',
    logoAsset: 'assets/images/logos/Bank/Bank_BCA.svg',
  ),
  WalletInstitutionOption(
    name: 'BCA Syariah',
    logoAsset: 'assets/images/logos/Bank/Bank_BCA_Syariah.svg',
  ),
  WalletInstitutionOption(
    name: 'Bank BJB',
    logoAsset: 'assets/images/logos/Bank/Bank_BJB.svg',
  ),
  WalletInstitutionOption(
    name: 'BNI',
    logoAsset: 'assets/images/logos/Bank/Bank_BNI.svg',
  ),
  WalletInstitutionOption(
    name: 'Bank BPD DIY',
    logoAsset: 'assets/images/logos/Bank/Bank_BPD_DIY.svg',
  ),
  WalletInstitutionOption(
    name: 'BRI',
    logoAsset: 'assets/images/logos/Bank/Bank_BRI.svg',
  ),
  WalletInstitutionOption(
    name: 'BRK Syariah',
    logoAsset: 'assets/images/logos/rendered/Bank_BRK_Syariah.png',
  ),
  WalletInstitutionOption(
    name: 'BSI',
    logoAsset: 'assets/images/logos/Bank/Bank_BSI.svg',
  ),
  WalletInstitutionOption(
    name: 'BTN',
    logoAsset: 'assets/images/logos/rendered/Bank_BTN.png',
  ),
  WalletInstitutionOption(
    name: 'CIMB Niaga',
    logoAsset: 'assets/images/logos/Bank/Bank_CIMB.svg',
  ),
  WalletInstitutionOption(
    name: 'Bank Danamon',
    logoAsset: 'assets/images/logos/rendered/Bank_Danamon.png',
  ),
  WalletInstitutionOption(
    name: 'Bank DKI',
    logoAsset: 'assets/images/logos/Bank/Bank_DKI.svg',
  ),
  WalletInstitutionOption(
    name: 'Bank Jago',
    logoAsset: 'assets/images/logos/Bank/Bank_Jago.svg',
  ),
  WalletInstitutionOption(
    name: 'Bank Jakarta',
    logoAsset: 'assets/images/logos/rendered/Bank_Jakarta.png',
  ),
  WalletInstitutionOption(
    name: 'Bank Jambi',
    logoAsset: 'assets/images/logos/rendered/Bank_Jambi.png',
  ),
  WalletInstitutionOption(
    name: 'Bank Jateng',
    logoAsset: 'assets/images/logos/Bank/Bank_Jateng.svg',
  ),
  WalletInstitutionOption(
    name: 'Bank Jatim',
    logoAsset: 'assets/images/logos/Bank/Bank_Jatim.svg',
  ),
  WalletInstitutionOption(
    name: 'Jenius',
    logoAsset: 'assets/images/logos/rendered/Bank_Jenius.png',
  ),
  WalletInstitutionOption(
    name: 'Bank Kalbar',
    logoAsset: 'assets/images/logos/rendered/Bank_Kalbar.png',
  ),
  WalletInstitutionOption(
    name: 'Bank Kalsel',
    logoAsset: 'assets/images/logos/rendered/Bank_Kalsel.png',
  ),
  WalletInstitutionOption(
    name: 'Bank Kalteng',
    logoAsset: 'assets/images/logos/rendered/Bank_Kalteng.png',
  ),
  WalletInstitutionOption(
    name: 'Bank Kaltimtara',
    logoAsset: 'assets/images/logos/rendered/Bank_Kaltimtara.png',
  ),
  WalletInstitutionOption(
    name: 'Bank Lampung',
    logoAsset: 'assets/images/logos/rendered/Bank_Lampung.png',
  ),
  WalletInstitutionOption(
    name: 'Bank Mandiri',
    logoAsset: 'assets/images/logos/Bank/Bank_Mandiri.svg',
  ),
  WalletInstitutionOption(
    name: 'Mandiri Syariah',
    logoAsset: 'assets/images/logos/Bank/Bank_Mandiri_Syariah.svg',
  ),
  WalletInstitutionOption(
    name: 'Bank Mega',
    logoAsset: 'assets/images/logos/Bank/Bank_Mega.svg',
  ),
  WalletInstitutionOption(
    name: 'Bank Mega Syariah',
    logoAsset: 'assets/images/logos/rendered/Bank_Mega_Syariah.png',
  ),
  WalletInstitutionOption(
    name: 'Bank Muamalat',
    logoAsset: 'assets/images/logos/rendered/Bank_Muamalat.png',
  ),
  WalletInstitutionOption(
    name: 'Bank Nagari',
    logoAsset: 'assets/images/logos/Bank/Bank_Nagari.svg',
  ),
  WalletInstitutionOption(
    name: 'Bank Neo Commerce',
    logoAsset: 'assets/images/logos/rendered/Bank_NEO.png',
  ),
  WalletInstitutionOption(
    name: 'OCBC',
    logoAsset: 'assets/images/logos/Bank/Bank_OCBC.svg',
  ),
  WalletInstitutionOption(
    name: 'Bank Papua',
    logoAsset: 'assets/images/logos/rendered/Bank_Papua.png',
  ),
  WalletInstitutionOption(
    name: 'PermataBank',
    logoAsset: 'assets/images/logos/Bank/Bank_Permata.svg',
  ),
  WalletInstitutionOption(
    name: 'SeaBank',
    logoAsset: 'assets/images/logos/Bank/Bank_SeaBank.svg',
  ),
  WalletInstitutionOption(
    name: 'Bank Sulselbar',
    logoAsset: 'assets/images/logos/rendered/Bank_SulSelbar.png',
  ),
  WalletInstitutionOption(
    name: 'Bank Sulteng',
    logoAsset: 'assets/images/logos/rendered/Bank_Sulteng.png',
  ),
  WalletInstitutionOption(
    name: 'Bank Sultra',
    logoAsset: 'assets/images/logos/rendered/Bank_Sultra.png',
  ),
  WalletInstitutionOption(
    name: 'Bank Sumsel Babel',
    logoAsset: 'assets/images/logos/rendered/Bank_Sumsel_Babel.png',
  ),
  WalletInstitutionOption(
    name: 'Bank Sumut',
    logoAsset: 'assets/images/logos/rendered/Bank_Sumut.png',
  ),
  WalletInstitutionOption(
    name: 'Superbank',
    logoAsset: 'assets/images/logos/Bank/Bank_Superbank.svg',
  ),
];

const List<WalletInstitutionOption> walletEWalletInstitutions = [
  WalletInstitutionOption(
    name: 'DANA',
    logoAsset: 'assets/images/logos/rendered/Ewallet_Dana.png',
  ),
  WalletInstitutionOption(
    name: 'GoPay',
    logoAsset: 'assets/images/logos/Ewallet/Ewallet_Gopay.svg',
  ),
  WalletInstitutionOption(
    name: 'LinkAja',
    logoAsset: 'assets/images/logos/Ewallet/Ewallet_LinkAja.svg',
  ),
  WalletInstitutionOption(
    name: 'OVO',
    logoAsset: 'assets/images/logos/Ewallet/Ewallet_OVO.svg',
  ),
  WalletInstitutionOption(
    name: 'ShopeePay',
    logoAsset: 'assets/images/logos/rendered/Ewallet_Shopeepay.png',
  ),
];

List<WalletInstitutionOption> walletInstitutionsFor(WalletType type) {
  switch (type) {
    case WalletType.bank:
    case WalletType.creditCard:
      return walletBankInstitutions;
    case WalletType.eWallet:
      return walletEWalletInstitutions;
    case WalletType.cash:
      return const [];
  }
}

const Map<String, Color> _walletBrandColors = {
  'Bank_Aceh': Color(0xFF087F48),
  'Bank_Banten': Color(0xFFE82028),
  'Bank_BCA': Color(0xFF0060AF),
  'Bank_BCA_Syariah': Color(0xFF00A6B5),
  'Bank_BJB': Color(0xFF1B517E),
  'Bank_BNI': Color(0xFFF15A22),
  'Bank_BPD_DIY': Color(0xFF35378F),
  'Bank_BRI': Color(0xFF00529C),
  'Bank_BRK_Syariah': Color(0xFF089048),
  'Bank_BSI': Color(0xFF00A39D),
  'Bank_BTN': Color(0xFF3265B2),
  'Bank_CIMB': Color(0xFF790008),
  'Bank_Danamon': Color(0xFF046148),
  'Bank_DKI': Color(0xFFE51D22),
  'Bank_Jago': Color(0xFFD98A00),
  'Bank_Jakarta': Color(0xFFE05028),
  'Bank_Jambi': Color(0xFFC03030),
  'Bank_Jateng': Color(0xFF000A63),
  'Bank_Jatim': Color(0xFFCF181F),
  'Bank_Jenius': Color(0xFF13A9E0),
  'Bank_Kalbar': Color(0xFF109048),
  'Bank_Kalsel': Color(0xFF5068B0),
  'Bank_Kalteng': Color(0xFFA83030),
  'Bank_Kaltimtara': Color(0xFF2080C8),
  'Bank_Lampung': Color(0xFF303870),
  'Bank_Mandiri': Color(0xFF003D79),
  'Bank_Mandiri_Syariah': Color(0xFF00583D),
  'Bank_Mega': Color(0xFF636466),
  'Bank_Mega_Syariah': Color(0xFF903088),
  'Bank_Muamalat': Color(0xFF503078),
  'Bank_Nagari': Color(0xFF404C94),
  'Bank_NEO': Color(0xFFC88800),
  'Bank_OCBC': Color(0xFFED1C24),
  'Bank_Papua': Color(0xFF284080),
  'Bank_Permata': Color(0xFF0064FF),
  'Bank_SeaBank': Color(0xFF2673DD),
  'Bank_SulSelbar': Color(0xFF4F8722),
  'Bank_Sulteng': Color(0xFF105890),
  'Bank_Sultra': Color(0xFF9A6E18),
  'Bank_Sumsel_Babel': Color(0xFF1287B4),
  'Bank_Sumut': Color(0xFF283040),
  'Bank_Superbank': Color(0xFF557800),
  'Ewallet_Dana': Color(0xFF348BC9),
  'Ewallet_Gopay': Color(0xFF008AAA),
  'Ewallet_LinkAja': Color(0xFFE82529),
  'Ewallet_OVO': Color(0xFF4B2489),
  'Ewallet_Shopeepay': Color(0xFFE85030),
};

Color walletBrandColorForAsset(String? asset) {
  if (asset == null || asset.isEmpty) return AppColors.info;

  final fileName = asset.substring(asset.lastIndexOf('/') + 1);
  final extensionIndex = fileName.lastIndexOf('.');
  final assetKey =
      extensionIndex < 0 ? fileName : fileName.substring(0, extensionIndex);
  return _walletBrandColors[assetKey] ?? AppColors.info;
}
