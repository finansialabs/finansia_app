import '../../domain/entities/bill_entity.dart';

enum BillsStatus { loading, data, empty, error }

enum BillsFilter { all, unpaid, paid, overdue }

extension BillsFilterLabel on BillsFilter {
  String get label => switch (this) {
        BillsFilter.all => 'Semua',
        BillsFilter.unpaid => 'Belum Lunas',
        BillsFilter.paid => 'Lunas',
        BillsFilter.overdue => 'Terlambat',
      };
}

class BillsState {
  const BillsState({
    this.status = BillsStatus.loading,
    this.bills = const [],
    this.filter = BillsFilter.all,
    this.isMutating = false,
    this.errorMessage,
    this.mutationError,
  });

  final BillsStatus status;
  final List<BillEntity> bills;
  final BillsFilter filter;
  final bool isMutating;
  final String? errorMessage;
  final String? mutationError;

  List<BillEntity> visibleBills(DateTime now) {
    return bills.where((bill) {
      final status = bill.statusAt(now);
      return switch (filter) {
        BillsFilter.all => true,
        BillsFilter.unpaid => status != BillStatus.paid,
        BillsFilter.paid => status == BillStatus.paid,
        BillsFilter.overdue => status == BillStatus.overdue,
      };
    }).toList(growable: false);
  }

  double unpaidTotal(DateTime now) {
    return bills
        .where((bill) => bill.statusAt(now) != BillStatus.paid)
        .fold(0, (total, bill) => total + bill.amount);
  }

  int paidCount(DateTime now) {
    return bills.where((bill) => bill.statusAt(now) == BillStatus.paid).length;
  }

  int overdueCount(DateTime now) {
    return bills
        .where((bill) => bill.statusAt(now) == BillStatus.overdue)
        .length;
  }

  BillsState copyWith({
    BillsStatus? status,
    List<BillEntity>? bills,
    BillsFilter? filter,
    bool? isMutating,
    String? errorMessage,
    String? mutationError,
    bool clearError = false,
    bool clearMutationError = false,
  }) {
    return BillsState(
      status: status ?? this.status,
      bills: bills ?? this.bills,
      filter: filter ?? this.filter,
      isMutating: isMutating ?? this.isMutating,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      mutationError:
          clearMutationError ? null : mutationError ?? this.mutationError,
    );
  }
}
