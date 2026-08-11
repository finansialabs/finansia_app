import '../../domain/entities/debt_entity.dart';
import '../../data/models/debt_model.dart';

enum DebtFilter { all, active, paid, overdue }

enum DebtStatusUI { initial, loading, empty, data, error }

class DebtState {
  final DebtStatusUI status;
  final List<DebtEntity> debts;
  final String? errorMessage;
  final DebtFilter filter;

  const DebtState({
    this.status = DebtStatusUI.initial,
    this.debts = const [],
    this.errorMessage,
    this.filter = DebtFilter.all,
  });

  DebtState copyWith({
    DebtStatusUI? status,
    List<DebtEntity>? debts,
    String? errorMessage,
    DebtFilter? filter,
  }) {
    return DebtState(
      status: status ?? this.status,
      debts: debts ?? this.debts,
      errorMessage: errorMessage,
      filter: filter ?? this.filter,
    );
  }

  List<DebtEntity> get visibleDebts {
    switch (filter) {
      case DebtFilter.all:
        return debts;
      case DebtFilter.active:
        return debts.where((d) => d.status == DebtStatus.active).toList();
      case DebtFilter.paid:
        return debts.where((d) => d.status == DebtStatus.paid).toList();
      case DebtFilter.overdue:
        return debts.where((d) => d.isOverdue).toList();
    }
  }

  double get totalDebt {
    return debts
        .where((d) => d.status == DebtStatus.active)
        .fold(0, (sum, debt) => sum + debt.remainingAmount);
  }

  double get totalPaid {
    return debts.fold(0, (sum, debt) => sum + debt.paidAmount);
  }

  int get overdueCount {
    return debts.where((d) => d.isOverdue).length;
  }
}
