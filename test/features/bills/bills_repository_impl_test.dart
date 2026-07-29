import 'package:finansia_app/core/result/app_result.dart';
import 'package:finansia_app/features/bills/data/datasources/bills_mock_data_source.dart';
import 'package:finansia_app/features/bills/data/repositories/bills_repository_impl.dart';
import 'package:finansia_app/features/bills/domain/entities/bill_entity.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late BillsRepositoryImpl repository;

  setUp(() {
    repository = BillsRepositoryImpl(
      BillsMockDataSource(now: DateTime(2026, 7, 30)),
    );
  });

  test('returns bills ordered by due date', () async {
    final result = await repository.getBills();

    expect(result, isA<AppSuccess<List<BillEntity>>>());
    final bills = (result as AppSuccess<List<BillEntity>>).data;
    expect(bills, hasLength(5));
    expect(
      bills.first.dueDate.isBefore(bills.last.dueDate),
      isTrue,
    );
  });

  test('adds a bill and returns it from detail', () async {
    final bill = _newBill();

    final added = await repository.addBill(bill);
    final detail = await repository.getBillById(bill.id);

    expect(added, isA<AppSuccess<BillEntity>>());
    expect((detail as AppSuccess<BillEntity>).data.name, bill.name);
  });

  test('marks a bill as paid', () async {
    final paidAt = DateTime(2026, 7, 30, 10);

    final result = await repository.markBillPaid('bill-electricity', paidAt);

    expect(result, isA<AppSuccess<BillEntity>>());
    expect((result as AppSuccess<BillEntity>).data.paidAt, paidAt);
  });
}

BillEntity _newBill() {
  return BillEntity(
    id: 'bill-new',
    name: 'Cloud Storage',
    category: BillCategory.subscription,
    amount: 59000,
    dueDate: DateTime(2026, 8, 10),
    frequency: BillFrequency.monthly,
    paymentWallet: 'BCA Tahapan',
    reminderEnabled: true,
  );
}
