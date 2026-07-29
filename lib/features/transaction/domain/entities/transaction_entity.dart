enum TransactionType { expense, income, transfer }

extension TransactionTypeLabel on TransactionType {
  String get label {
    switch (this) {
      case TransactionType.expense:
        return 'Pengeluaran';
      case TransactionType.income:
        return 'Pemasukan';
      case TransactionType.transfer:
        return 'Transfer';
    }
  }
}

class TransactionEntity {
  const TransactionEntity({
    required this.id,
    required this.title,
    required this.category,
    required this.amount,
    required this.date,
    required this.type,
    required this.sourceWallet,
    this.destinationWallet,
    this.note,
  });

  final String id;
  final String title;
  final String category;
  final double amount;
  final DateTime date;
  final TransactionType type;
  final String sourceWallet;
  final String? destinationWallet;
  final String? note;
}
