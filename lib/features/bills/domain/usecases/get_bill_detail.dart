import '../../../../core/result/app_result.dart';
import '../entities/bill_entity.dart';
import '../repositories/bills_repository.dart';

class GetBillDetail {
  const GetBillDetail(this._repository);

  final BillsRepository _repository;

  Future<AppResult<BillEntity>> call(String id) => _repository.getBillById(id);
}
