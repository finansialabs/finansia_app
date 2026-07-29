import '../../domain/entities/transaction_entity.dart';
import '../models/transaction_model.dart';
import 'transaction_data_source.dart';

class TransactionMockDataSource implements TransactionDataSource {
  TransactionMockDataSource() : _transactions = _buildTransactions();

  final List<TransactionModel> _transactions;

  @override
  Future<List<TransactionModel>> getTransactions() async {
    await Future<void>.delayed(const Duration(milliseconds: 450));
    return List<TransactionModel>.unmodifiable(_transactions);
  }

  @override
  Future<TransactionModel> getTransactionById(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return _transactions.firstWhere(
      (transaction) => transaction.id == id,
      orElse: () => throw StateError('Transaksi tidak ditemukan'),
    );
  }

  static List<TransactionModel> _buildTransactions() {
    const expenses = [
      ('Makan Siang', 'Makanan & Minuman', 45000.0),
      ('Belanja Bulanan', 'Kebutuhan Pokok', 1250000.0),
      ('Topup Transportasi', 'Transportasi', 150000.0),
      ('Tagihan Internet', 'Tagihan', 425000.0),
      ('Kopi dan Camilan', 'Makanan & Minuman', 68000.0),
    ];
    const incomes = [
      ('Gaji Bulanan', 'Pendapatan', 8000000.0),
      ('Proyek Freelance', 'Pendapatan Tambahan', 2750000.0),
      ('Pengembalian Dana', 'Refund', 350000.0),
    ];
    const transfers = [
      ('Transfer ke GoPay', 'Transfer Dompet', 250000.0),
      ('Transfer ke BCA', 'Transfer Antar Dompet', 1000000.0),
    ];
    const wallets = ['Dompet Utama', 'BCA Tahapan', 'GoPay'];
    final anchorDate = DateTime(2026, 7, 29, 12);

    return List<TransactionModel>.generate(64, (index) {
      final TransactionType type;
      if (index % 7 == 0) {
        type = TransactionType.income;
      } else if (index % 5 == 0) {
        type = TransactionType.transfer;
      } else {
        type = TransactionType.expense;
      }

      final sourceWallet = wallets[index % wallets.length];
      final date = anchorDate.subtract(
        Duration(days: index ~/ 2, hours: (index % 2) * 3),
      );

      switch (type) {
        case TransactionType.expense:
          final item = expenses[index % expenses.length];
          return TransactionModel(
            id: 'expense-$index',
            title: item.$1,
            category: item.$2,
            amount: item.$3 + ((index % 3) * 10000),
            date: date,
            type: type,
            sourceWallet: sourceWallet,
            note: 'Pengeluaran tercatat melalui aplikasi Finansia.',
          );
        case TransactionType.income:
          final item = incomes[index % incomes.length];
          return TransactionModel(
            id: 'income-$index',
            title: item.$1,
            category: item.$2,
            amount: item.$3 + ((index % 2) * 250000),
            date: date,
            type: type,
            sourceWallet: sourceWallet,
            note: 'Dana masuk telah diterima dan dikonfirmasi.',
          );
        case TransactionType.transfer:
          final item = transfers[index % transfers.length];
          return TransactionModel(
            id: 'transfer-$index',
            title: item.$1,
            category: item.$2,
            amount: item.$3 + ((index % 4) * 50000),
            date: date,
            type: type,
            sourceWallet: sourceWallet,
            destinationWallet: wallets[(index + 1) % wallets.length],
            note: 'Pemindahan saldo antar dompet milik pengguna.',
          );
      }
    });
  }
}
