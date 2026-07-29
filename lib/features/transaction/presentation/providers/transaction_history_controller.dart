import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/result/app_result.dart';
import '../../data/datasources/transaction_data_source.dart';
import '../../data/datasources/transaction_mock_data_source.dart';
import '../../data/repositories/transaction_repository_impl.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../domain/entities/transaction_filter.dart';
import '../../domain/repositories/transaction_repository.dart';
import '../../domain/usecases/get_transaction_detail.dart';
import '../../domain/usecases/get_transactions.dart';
import 'transaction_history_state.dart';

final transactionDataSourceProvider = Provider<TransactionDataSource>((ref) {
  return TransactionMockDataSource();
});

final transactionRepositoryProvider = Provider<TransactionRepository>((ref) {
  return TransactionRepositoryImpl(ref.watch(transactionDataSourceProvider));
});

final getTransactionsProvider = Provider<GetTransactions>((ref) {
  return GetTransactions(ref.watch(transactionRepositoryProvider));
});

final getTransactionDetailProvider = Provider<GetTransactionDetail>((ref) {
  return GetTransactionDetail(ref.watch(transactionRepositoryProvider));
});

final transactionHistoryControllerProvider = StateNotifierProvider.autoDispose<
    TransactionHistoryController, TransactionHistoryState>((ref) {
  return TransactionHistoryController(ref.watch(getTransactionsProvider));
});

final transactionDetailProvider = FutureProvider.autoDispose
    .family<TransactionEntity, String>((ref, id) async {
  final result = await ref.watch(getTransactionDetailProvider)(id);
  if (result is AppSuccess<TransactionEntity>) return result.data;
  final failure = (result as AppError<TransactionEntity>).failure;
  throw StateError(failure.message);
});

class TransactionHistoryController
    extends StateNotifier<TransactionHistoryState> {
  TransactionHistoryController(this._getTransactions)
      : super(const TransactionHistoryState()) {
    loadInitial();
  }

  static const int _pageSize = 20;

  final GetTransactions _getTransactions;
  int _requestGeneration = 0;

  Future<void> loadInitial() async {
    final requestGeneration = ++_requestGeneration;
    final activeFilter = state.filter;
    state = state.copyWith(
      status: TransactionHistoryStatus.loading,
      transactions: const [],
      hasMore: true,
      isLoadingMore: false,
      clearError: true,
    );

    final result = await _getTransactions(
      filter: activeFilter,
      offset: 0,
      limit: _pageSize,
    );
    if (!mounted || requestGeneration != _requestGeneration) return;

    if (result is AppSuccess<List<TransactionEntity>>) {
      state = state.copyWith(
        status: TransactionHistoryStatus.data,
        transactions: result.data,
        hasMore: result.data.length == _pageSize,
        clearError: true,
      );
      return;
    }

    final failure = (result as AppError<List<TransactionEntity>>).failure;
    state = state.copyWith(
      status: TransactionHistoryStatus.error,
      errorMessage: failure.message,
      hasMore: false,
    );
  }

  Future<void> loadMore() async {
    if (state.status != TransactionHistoryStatus.data ||
        state.isLoadingMore ||
        !state.hasMore) {
      return;
    }

    final requestGeneration = _requestGeneration;
    final activeFilter = state.filter;
    state = state.copyWith(isLoadingMore: true, clearError: true);
    final result = await _getTransactions(
      filter: activeFilter,
      offset: state.transactions.length,
      limit: _pageSize,
    );
    if (!mounted || requestGeneration != _requestGeneration) return;

    if (result is AppSuccess<List<TransactionEntity>>) {
      state = state.copyWith(
        transactions: [...state.transactions, ...result.data],
        hasMore: result.data.length == _pageSize,
        isLoadingMore: false,
      );
      return;
    }

    final failure = (result as AppError<List<TransactionEntity>>).failure;
    state = state.copyWith(
      isLoadingMore: false,
      errorMessage: failure.message,
    );
  }

  Future<void> setType(TransactionType? type) {
    state = state.copyWith(
      filter: state.filter.copyWith(type: type, clearType: type == null),
    );
    return loadInitial();
  }

  Future<void> setQuery(String query) {
    state = state.copyWith(filter: state.filter.copyWith(query: query));
    return loadInitial();
  }

  Future<void> applyFilter({
    TransactionType? type,
    String query = '',
  }) {
    state = state.copyWith(
      filter: TransactionFilter(type: type, query: query),
    );
    return loadInitial();
  }

  Future<void> setDateRange(DateTime start, DateTime end) {
    state = state.copyWith(
      filter: state.filter.copyWith(startDate: start, endDate: end),
    );
    return loadInitial();
  }

  Future<void> clearDateRange() {
    state = state.copyWith(
      filter: state.filter.copyWith(clearDateRange: true),
    );
    return loadInitial();
  }
}
