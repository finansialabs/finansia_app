import '../../domain/entities/bill_entity.dart';
import '../models/bill_model.dart';
import 'bills_data_source.dart';

class BillsMockDataSource implements BillsDataSource {
  BillsMockDataSource({DateTime? now})
      : _bills = _buildBills(now ?? DateTime.now());

  final List<BillModel> _bills;

  @override
  Future<List<BillModel>> getBills() async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    return List<BillModel>.unmodifiable(_bills);
  }

  @override
  Future<BillModel> getBillById(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 220));
    return _bills.firstWhere(
      (bill) => bill.id == id,
      orElse: () => throw StateError('Tagihan tidak ditemukan.'),
    );
  }

  @override
  Future<BillModel> addBill(BillModel bill) async {
    await Future<void>.delayed(const Duration(milliseconds: 450));
    _bills.add(bill);
    return bill;
  }

  @override
  Future<BillModel> markBillPaid(String id, DateTime paidAt) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    final index = _bills.indexWhere((bill) => bill.id == id);
    if (index < 0) throw StateError('Tagihan tidak ditemukan.');
    final updated = _bills[index].copyWith(paidAt: paidAt);
    _bills[index] = updated;
    return updated;
  }

  static List<BillModel> _buildBills(DateTime now) {
    final today = DateTime(now.year, now.month, now.day);
    return [
      BillModel(
        id: 'bill-electricity',
        name: 'Listrik Rumah',
        category: BillCategory.utility,
        amount: 425000,
        dueDate: today.add(const Duration(days: 2)),
        frequency: BillFrequency.monthly,
        paymentWallet: 'BCA Tahapan',
        reminderEnabled: true,
        note: 'Token dan pemakaian listrik bulan berjalan.',
      ),
      BillModel(
        id: 'bill-netflix',
        name: 'Netflix',
        category: BillCategory.subscription,
        amount: 186000,
        dueDate: today.subtract(const Duration(days: 5)),
        frequency: BillFrequency.monthly,
        paymentWallet: 'Mandiri Visa',
        reminderEnabled: true,
        paidAt: today.subtract(const Duration(days: 6)),
      ),
      BillModel(
        id: 'bill-internet',
        name: 'Internet Rumah',
        category: BillCategory.utility,
        amount: 375000,
        dueDate: today.subtract(const Duration(days: 3)),
        frequency: BillFrequency.monthly,
        paymentWallet: 'BCA Tahapan',
        reminderEnabled: true,
        note: 'Paket internet rumah 100 Mbps.',
      ),
      BillModel(
        id: 'bill-rent',
        name: 'Sewa Kos',
        category: BillCategory.housing,
        amount: 1800000,
        dueDate: today.add(const Duration(days: 12)),
        frequency: BillFrequency.monthly,
        paymentWallet: 'BCA Tahapan',
        reminderEnabled: true,
      ),
      BillModel(
        id: 'bill-insurance',
        name: 'Asuransi Kesehatan',
        category: BillCategory.insurance,
        amount: 650000,
        dueDate: today.add(const Duration(days: 28)),
        frequency: BillFrequency.monthly,
        paymentWallet: 'BCA Tahapan',
        reminderEnabled: false,
      ),
    ];
  }
}
