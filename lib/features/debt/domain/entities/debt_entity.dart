import '../../data/models/debt_model.dart';

class DebtEntity {
  final String id;
  final String name;
  final String? description;
  final double amount;
  final double paidAmount;
  final DebtType type;
  final DebtStatus status;
  final DateTime createdAt;
  final DateTime? dueDate;
  final DateTime? paidAt;
  final String? creditorName;
  final double? interestRate;
  final int? installmentMonths;

  const DebtEntity({
    required this.id,
    required this.name,
    this.description,
    required this.amount,
    this.paidAmount = 0,
    required this.type,
    required this.status,
    required this.createdAt,
    this.dueDate,
    this.paidAt,
    this.creditorName,
    this.interestRate,
    this.installmentMonths,
  });

  double get remainingAmount => amount - paidAmount;
  double get progress => amount > 0 ? paidAmount / amount : 0;
  bool get isFullyPaid => paidAmount >= amount;
  bool get isOverdue =>
      status == DebtStatus.active &&
      dueDate != null &&
      dueDate!.isBefore(DateTime.now());
}
