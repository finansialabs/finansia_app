import '../../../../core/result/app_result.dart';
import '../entities/bill_entity.dart';

abstract interface class BillsRepository {
  Future<AppResult<List<BillEntity>>> getBills();

  Future<AppResult<BillEntity>> getBillById(String id);

  Future<AppResult<BillEntity>> addBill(BillEntity bill);

  Future<AppResult<BillEntity>> markBillPaid(String id, DateTime paidAt);
}
