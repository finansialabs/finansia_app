import '../../../../core/result/app_result.dart';
import '../entities/transaction_entity.dart';
import '../entities/transaction_filter.dart';

abstract interface class TransactionRepository {
  Future<AppResult<List<TransactionEntity>>> getTransactions({
    required TransactionFilter filter,
    required int offset,
    required int limit,
  });

  Future<AppResult<TransactionEntity>> getTransactionById(String id);
}
