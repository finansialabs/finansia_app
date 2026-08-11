import '../../../../core/result/app_result.dart';
import '../entities/bill_entity.dart';
import '../repositories/bills_repository.dart';

class MarkBillPaid {
  const MarkBillPaid(this._repository);

  final BillsRepository _repository;

  Future<AppResult<BillEntity>> call(String id, DateTime paidAt) =>
      _repository.markBillPaid(id, paidAt);
}
