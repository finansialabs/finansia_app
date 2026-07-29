import '../../../../core/result/app_result.dart';
import '../entities/bill_entity.dart';
import '../repositories/bills_repository.dart';

class AddBill {
  const AddBill(this._repository);

  final BillsRepository _repository;

  Future<AppResult<BillEntity>> call(BillEntity bill) =>
      _repository.addBill(bill);
}
