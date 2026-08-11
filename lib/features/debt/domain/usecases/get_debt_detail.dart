import '../../../../core/result/app_result.dart';
import '../entities/debt_entity.dart';
import '../repositories/debt_repository.dart';

class GetDebtDetail {
  final DebtRepository _repository;

  const GetDebtDetail(this._repository);

  Future<AppResult<DebtEntity>> call(String id) async {
    return _repository.getDebtById(id);
  }
}
