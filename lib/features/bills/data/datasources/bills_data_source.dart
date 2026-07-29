import '../models/bill_model.dart';

abstract interface class BillsDataSource {
  Future<List<BillModel>> getBills();

  Future<BillModel> getBillById(String id);

  Future<BillModel> addBill(BillModel bill);

  Future<BillModel> markBillPaid(String id, DateTime paidAt);
}
