import '../../domain/entities/debt_entity.dart';

enum DebtType { personal, loan, creditCard, other }

enum DebtStatus { active, paid, overdue }

class DebtModel {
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

  const DebtModel({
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

  DebtEntity toEntity() {
    return DebtEntity(
      id: id,
      name: name,
      description: description,
      amount: amount,
      paidAmount: paidAmount,
      type: type,
      status: status,
      createdAt: createdAt,
      dueDate: dueDate,
      paidAt: paidAt,
      creditorName: creditorName,
      interestRate: interestRate,
      installmentMonths: installmentMonths,
    );
  }

  factory DebtModel.fromEntity(DebtEntity entity) {
    return DebtModel(
      id: entity.id,
      name: entity.name,
      description: entity.description,
      amount: entity.amount,
      paidAmount: entity.paidAmount,
      type: entity.type,
      status: entity.status,
      createdAt: entity.createdAt,
      dueDate: entity.dueDate,
      paidAt: entity.paidAt,
      creditorName: entity.creditorName,
      interestRate: entity.interestRate,
      installmentMonths: entity.installmentMonths,
    );
  }

  double get remainingAmount => amount - paidAmount;
  double get progress => amount > 0 ? paidAmount / amount : 0;
  bool get isFullyPaid => paidAmount >= amount;
  bool get isOverdue =>
      status == DebtStatus.active &&
      dueDate != null &&
      dueDate!.isBefore(DateTime.now());
}
