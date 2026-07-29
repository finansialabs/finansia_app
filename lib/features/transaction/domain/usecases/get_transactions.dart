import '../../../../core/result/app_result.dart';
import '../entities/transaction_entity.dart';
import '../entities/transaction_filter.dart';
import '../repositories/transaction_repository.dart';

class GetTransactions {
  const GetTransactions(this._repository);

  final TransactionRepository _repository;

  Future<AppResult<List<TransactionEntity>>> call({
    required TransactionFilter filter,
    required int offset,
    int limit = 20,
  }) {
    return _repository.getTransactions(
      filter: filter,
      offset: offset,
      limit: limit,
    );
  }
}
