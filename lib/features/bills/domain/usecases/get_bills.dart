import '../../../../core/result/app_result.dart';
import '../entities/bill_entity.dart';
import '../repositories/bills_repository.dart';

class GetBills {
  const GetBills(this._repository);

  final BillsRepository _repository;

  Future<AppResult<List<BillEntity>>> call() => _repository.getBills();
}
