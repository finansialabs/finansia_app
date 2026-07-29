import '../../domain/entities/bill_entity.dart';

class BillModel {
  const BillModel({
    required this.id,
    required this.name,
    required this.category,
    required this.amount,
    required this.dueDate,
    required this.frequency,
    required this.paymentWallet,
    required this.reminderEnabled,
    this.note,
    this.paidAt,
  });

  final String id;
  final String name;
  final BillCategory category;
  final double amount;
  final DateTime dueDate;
  final BillFrequency frequency;
  final String paymentWallet;
  final bool reminderEnabled;
  final String? note;
  final DateTime? paidAt;

  factory BillModel.fromEntity(BillEntity entity) {
    return BillModel(
      id: entity.id,
      name: entity.name,
      category: entity.category,
      amount: entity.amount,
      dueDate: entity.dueDate,
      frequency: entity.frequency,
      paymentWallet: entity.paymentWallet,
      reminderEnabled: entity.reminderEnabled,
      note: entity.note,
      paidAt: entity.paidAt,
    );
  }

  factory BillModel.fromMap(Map<String, Object?> map) {
    return BillModel(
      id: map['id']! as String,
      name: map['name']! as String,
      category: BillCategory.values.byName(map['category']! as String),
      amount: (map['amount']! as num).toDouble(),
      dueDate: DateTime.parse(map['due_date']! as String),
      frequency: BillFrequency.values.byName(map['frequency']! as String),
      paymentWallet: map['payment_wallet']! as String,
      reminderEnabled: map['reminder_enabled']! as bool,
      note: map['note'] as String?,
      paidAt: map['paid_at'] == null
          ? null
          : DateTime.parse(map['paid_at']! as String),
    );
  }

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'name': name,
      'category': category.name,
      'amount': amount,
      'due_date': dueDate.toIso8601String(),
      'frequency': frequency.name,
      'payment_wallet': paymentWallet,
      'reminder_enabled': reminderEnabled,
      'note': note,
      'paid_at': paidAt?.toIso8601String(),
    };
  }

  BillEntity toEntity() {
    return BillEntity(
      id: id,
      name: name,
      category: category,
      amount: amount,
      dueDate: dueDate,
      frequency: frequency,
      paymentWallet: paymentWallet,
      reminderEnabled: reminderEnabled,
      note: note,
      paidAt: paidAt,
    );
  }

  BillModel copyWith({DateTime? paidAt}) {
    return BillModel(
      id: id,
      name: name,
      category: category,
      amount: amount,
      dueDate: dueDate,
      frequency: frequency,
      paymentWallet: paymentWallet,
      reminderEnabled: reminderEnabled,
      note: note,
      paidAt: paidAt ?? this.paidAt,
    );
  }
}
