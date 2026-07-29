import 'package:finansia_app/features/wallet/data/models/wallet_data.dart';
import 'package:finansia_app/features/wallet/presentation/constants/wallet_institutions.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('walletAccountNumberRuleFor', () {
    test('BNI only accepts 10 digits', () {
      final bni = walletBankInstitutions.firstWhere(
        (institution) => institution.name == 'BNI',
      );
      final rule = walletAccountNumberRuleFor(WalletType.bank, bni);

      expect(rule.accepts('1234567890'), isTrue);
      expect(rule.accepts('123456789'), isFalse);
      expect(rule.accepts('12345678901'), isFalse);
    });

    test('e-wallet accepts registered phone numbers with 10-12 digits', () {
      final rule = walletAccountNumberRuleFor(WalletType.eWallet, null);

      expect(rule.accepts('0812345678'), isTrue);
      expect(rule.accepts('081234567890'), isTrue);
      expect(rule.accepts('081234567'), isFalse);
      expect(rule.accepts('0812345678901'), isFalse);
    });

    test('credit card only accepts 16 digits', () {
      final rule = walletAccountNumberRuleFor(WalletType.creditCard, null);

      expect(rule.accepts('4612345678901048'), isTrue);
      expect(rule.accepts('461234567890104'), isFalse);
    });

    test('bank without an exact rule accepts 10-16 digits', () {
      final bankAceh = walletBankInstitutions.first;
      final rule = walletAccountNumberRuleFor(WalletType.bank, bankAceh);

      expect(rule.accepts('1234567890'), isTrue);
      expect(rule.accepts('1234567890123456'), isTrue);
      expect(rule.accepts('123456789'), isFalse);
    });
  });
}
