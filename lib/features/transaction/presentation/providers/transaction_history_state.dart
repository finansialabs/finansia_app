import '../../domain/entities/transaction_entity.dart';
import '../../domain/entities/transaction_filter.dart';

enum TransactionHistoryStatus { loading, data, error }

class TransactionHistoryState {
  const TransactionHistoryState({
    this.status = TransactionHistoryStatus.loading,
    this.transactions = const [],
    this.filter = const TransactionFilter(),
    this.hasMore = true,
    this.isLoadingMore = false,
    this.errorMessage,
  });

  final TransactionHistoryStatus status;
  final List<TransactionEntity> transactions;
  final TransactionFilter filter;
  final bool hasMore;
  final bool isLoadingMore;
  final String? errorMessage;

  TransactionHistoryState copyWith({
    TransactionHistoryStatus? status,
    List<TransactionEntity>? transactions,
    TransactionFilter? filter,
    bool? hasMore,
    bool? isLoadingMore,
    String? errorMessage,
    bool clearError = false,
  }) {
    return TransactionHistoryState(
      status: status ?? this.status,
      transactions: transactions ?? this.transactions,
      filter: filter ?? this.filter,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}
