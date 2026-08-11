import '../models/debt_model.dart';
export '../models/debt_model.dart';

class DebtMockDataSource {
  final List<DebtModel> _mockDebts = [
    DebtModel(
      id: 'debt-1',
      name: 'Pinjaman Bank Mandiri',
      description: 'Pinjaman untuk renovasi rumah',
      amount: 50000000,
      paidAmount: 25000000,
      type: DebtType.loan,
      status: DebtStatus.active,
      createdAt: DateTime.now().subtract(const Duration(days: 90)),
      dueDate: DateTime.now().add(const Duration(days: 180)),
      creditorName: 'Bank Mandiri',
      interestRate: 8.5,
      installmentMonths: 24,
    ),
    DebtModel(
      id: 'debt-2',
      name: 'Kartu Kredit BCA',
      description: 'Tagihan kartu kredit bulanan',
      amount: 5000000,
      paidAmount: 0,
      type: DebtType.creditCard,
      status: DebtStatus.overdue,
      createdAt: DateTime.now().subtract(const Duration(days: 45)),
      dueDate: DateTime.now().subtract(const Duration(days: 5)),
      creditorName: 'BCA',
    ),
    DebtModel(
      id: 'debt-3',
      name: 'Pinjaman ke Budi',
      description: 'Pinjaman pribadi',
      amount: 2000000,
      paidAmount: 2000000,
      type: DebtType.personal,
      status: DebtStatus.paid,
      createdAt: DateTime.now().subtract(const Duration(days: 60)),
      paidAt: DateTime.now().subtract(const Duration(days: 10)),
    ),
  ];

  Future<List<DebtModel>> getDebts() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return _mockDebts;
  }

  Future<DebtModel> getDebtById(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _mockDebts.firstWhere((debt) => debt.id == id);
  }

  Future<DebtModel> addDebt(DebtModel debt) async {
    await Future.delayed(const Duration(milliseconds: 600));
    _mockDebts.add(debt);
    return debt;
  }

  Future<DebtModel> updateDebt(DebtModel debt) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final index = _mockDebts.indexWhere((d) => d.id == debt.id);
    if (index != -1) {
      _mockDebts[index] = debt;
    }
    return debt;
  }

  Future<void> deleteDebt(String id) async {
    await Future.delayed(const Duration(milliseconds: 400));
    _mockDebts.removeWhere((debt) => debt.id == id);
  }

  Future<List<DebtModel>> getOverdueDebts() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return _mockDebts
        .where((debt) =>
            debt.status == DebtStatus.active &&
            debt.dueDate != null &&
            debt.dueDate!.isBefore(DateTime.now()))
        .toList();
  }

  Future<double> getTotalDebt() async {
    await Future.delayed(const Duration(milliseconds: 400));
    double total = 0;
    for (final debt in _mockDebts) {
      if (debt.status == DebtStatus.active) {
        total += debt.remainingAmount;
      }
    }
    return total;
  }

  Future<double> getTotalPaid() async {
    await Future.delayed(const Duration(milliseconds: 400));
    double total = 0;
    for (final debt in _mockDebts) {
      total += debt.paidAmount;
    }
    return total;
  }
}
