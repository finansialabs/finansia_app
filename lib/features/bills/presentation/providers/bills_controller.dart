import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/result/app_result.dart';
import '../../data/datasources/bills_data_source.dart';
import '../../data/datasources/bills_mock_data_source.dart';
import '../../data/repositories/bills_repository_impl.dart';
import '../../domain/entities/bill_entity.dart';
import '../../domain/repositories/bills_repository.dart';
import '../../domain/usecases/add_bill.dart';
import '../../domain/usecases/get_bill_detail.dart';
import '../../domain/usecases/get_bills.dart';
import '../../domain/usecases/mark_bill_paid.dart';
import 'bills_state.dart';

final billsDataSourceProvider = Provider<BillsDataSource>((ref) {
  return BillsMockDataSource();
});

final billsRepositoryProvider = Provider<BillsRepository>((ref) {
  return BillsRepositoryImpl(ref.watch(billsDataSourceProvider));
});

final getBillsProvider = Provider<GetBills>((ref) {
  return GetBills(ref.watch(billsRepositoryProvider));
});

final getBillDetailProvider = Provider<GetBillDetail>((ref) {
  return GetBillDetail(ref.watch(billsRepositoryProvider));
});

final addBillProvider = Provider<AddBill>((ref) {
  return AddBill(ref.watch(billsRepositoryProvider));
});

final markBillPaidProvider = Provider<MarkBillPaid>((ref) {
  return MarkBillPaid(ref.watch(billsRepositoryProvider));
});

final billsControllerProvider =
    StateNotifierProvider.autoDispose<BillsController, BillsState>((ref) {
  return BillsController(
    ref.watch(getBillsProvider),
    ref.watch(addBillProvider),
    ref.watch(markBillPaidProvider),
  );
});

final billDetailProvider =
    FutureProvider.autoDispose.family<BillEntity, String>((ref, id) async {
  final result = await ref.watch(getBillDetailProvider)(id);
  if (result is AppSuccess<BillEntity>) return result.data;
  final failure = (result as AppError<BillEntity>).failure;
  throw StateError(failure.message);
});

class BillsController extends StateNotifier<BillsState> {
  BillsController(this._getBills, this._addBill, this._markBillPaid)
      : super(const BillsState()) {
    load();
  }

  final GetBills _getBills;
  final AddBill _addBill;
  final MarkBillPaid _markBillPaid;
  int _requestGeneration = 0;

  Future<void> load() async {
    final requestGeneration = ++_requestGeneration;
    state = state.copyWith(
      status: BillsStatus.loading,
      clearError: true,
    );

    final result = await _getBills();
    if (!mounted || requestGeneration != _requestGeneration) return;

    if (result is AppSuccess<List<BillEntity>>) {
      state = state.copyWith(
        status: result.data.isEmpty ? BillsStatus.empty : BillsStatus.data,
        bills: result.data,
        clearError: true,
      );
      return;
    }

    final failure = (result as AppError<List<BillEntity>>).failure;
    state = state.copyWith(
      status: BillsStatus.error,
      errorMessage: failure.message,
    );
  }

  void selectFilter(BillsFilter filter) {
    state = state.copyWith(filter: filter);
  }

  Future<bool> add(BillEntity bill) async {
    if (state.isMutating) return false;
    state = state.copyWith(
      isMutating: true,
      clearMutationError: true,
    );
    final result = await _addBill(bill);
    if (!mounted) return false;

    if (result is AppSuccess<BillEntity>) {
      final updated = [...state.bills, result.data]
        ..sort((first, second) => first.dueDate.compareTo(second.dueDate));
      state = state.copyWith(
        status: BillsStatus.data,
        bills: updated,
        isMutating: false,
        clearMutationError: true,
      );
      return true;
    }

    final failure = (result as AppError<BillEntity>).failure;
    state = state.copyWith(
      isMutating: false,
      mutationError: failure.message,
    );
    return false;
  }

  Future<bool> markPaid(String id, DateTime paidAt) async {
    if (state.isMutating) return false;
    state = state.copyWith(
      isMutating: true,
      clearMutationError: true,
    );
    final result = await _markBillPaid(id, paidAt);
    if (!mounted) return false;

    if (result is AppSuccess<BillEntity>) {
      final updated = state.bills
          .map((bill) => bill.id == id ? result.data : bill)
          .toList(growable: false);
      state = state.copyWith(
        bills: updated,
        isMutating: false,
        clearMutationError: true,
      );
      return true;
    }

    final failure = (result as AppError<BillEntity>).failure;
    state = state.copyWith(
      isMutating: false,
      mutationError: failure.message,
    );
    return false;
  }
}
