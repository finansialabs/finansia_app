import '../../domain/entities/transaction_entity.dart';

class TransactionModel {
  const TransactionModel({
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

  factory TransactionModel.fromMap(Map<String, Object?> map) {
    return TransactionModel(
      id: map['id']! as String,
      title: map['title']! as String,
      category: map['category']! as String,
      amount: (map['amount']! as num).toDouble(),
      date: DateTime.parse(map['date']! as String),
      type: TransactionType.values.byName(map['type']! as String),
      sourceWallet: map['source_wallet']! as String,
      destinationWallet: map['destination_wallet'] as String?,
      note: map['note'] as String?,
    );
  }

  TransactionEntity toEntity() {
    return TransactionEntity(
      id: id,
      title: title,
      category: category,
      amount: amount,
      date: date,
      type: type,
      sourceWallet: sourceWallet,
      destinationWallet: destinationWallet,
      note: note,
    );
  }
}
