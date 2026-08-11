import '../../../../core/result/app_result.dart';
import '../entities/debt_entity.dart';
import '../repositories/debt_repository.dart';

class UpdateDebt {
  final DebtRepository _repository;

  const UpdateDebt(this._repository);

  Future<AppResult<DebtEntity>> call(DebtEntity debt) async {
    return _repository.updateDebt(debt);
  }
}
