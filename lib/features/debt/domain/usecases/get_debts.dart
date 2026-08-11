import '../../../../core/result/app_result.dart';
import '../entities/debt_entity.dart';
import '../repositories/debt_repository.dart';

class GetDebts {
  final DebtRepository _repository;

  const GetDebts(this._repository);

  Future<AppResult<List<DebtEntity>>> call() async {
    return _repository.getDebts();
  }
}
