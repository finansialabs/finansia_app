import 'package:finansia_app/features/bills/domain/entities/bill_entity.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('BillEntity statusAt', () {
    final now = DateTime(2026, 7, 30, 14);

    test('returns scheduled when due date is more than three days away', () {
      expect(_bill(now.add(const Duration(days: 4))).statusAt(now),
          BillStatus.scheduled);
    });

    test('returns due soon from today through the next three days', () {
      expect(_bill(now.add(const Duration(days: 3))).statusAt(now),
          BillStatus.dueSoon);
      expect(_bill(now).statusAt(now), BillStatus.dueSoon);
    });

    test('returns overdue when unpaid due date has passed', () {
      expect(_bill(now.subtract(const Duration(days: 1))).statusAt(now),
          BillStatus.overdue);
    });

    test('paid status takes precedence over due date', () {
      final bill = _bill(
        now.subtract(const Duration(days: 5)),
        paidAt: now.subtract(const Duration(days: 6)),
      );
      expect(bill.statusAt(now), BillStatus.paid);
    });
  });
}

BillEntity _bill(DateTime dueDate, {DateTime? paidAt}) {
  return BillEntity(
    id: 'bill-test',
    name: 'Tagihan Test',
    category: BillCategory.utility,
    amount: 100000,
    dueDate: dueDate,
    frequency: BillFrequency.monthly,
    paymentWallet: 'Dompet Utama',
    reminderEnabled: true,
    paidAt: paidAt,
  );
}
