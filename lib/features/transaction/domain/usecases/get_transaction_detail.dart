import '../../../../core/result/app_result.dart';
import '../entities/transaction_entity.dart';
import '../repositories/transaction_repository.dart';

class GetTransactionDetail {
  const GetTransactionDetail(this._repository);

  final TransactionRepository _repository;

  Future<AppResult<TransactionEntity>> call(String id) {
    return _repository.getTransactionById(id);
  }
}
