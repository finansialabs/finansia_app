import '../../../../core/errors/app_failure.dart';
import '../../../../core/result/app_result.dart';
import '../../domain/entities/bill_entity.dart';
import '../../domain/repositories/bills_repository.dart';
import '../datasources/bills_data_source.dart';
import '../models/bill_model.dart';

class BillsRepositoryImpl implements BillsRepository {
  const BillsRepositoryImpl(this._dataSource);

  final BillsDataSource _dataSource;

  @override
  Future<AppResult<List<BillEntity>>> getBills() async {
    try {
      final models = await _dataSource.getBills();
      final bills = models.map((model) => model.toEntity()).toList()
        ..sort((first, second) => first.dueDate.compareTo(second.dueDate));
      return AppSuccess<List<BillEntity>>(bills);
    } catch (error) {
      return AppError<List<BillEntity>>(
        AppFailure('Gagal memuat daftar tagihan.', cause: error),
      );
    }
  }

  @override
  Future<AppResult<BillEntity>> getBillById(String id) async {
    try {
      final model = await _dataSource.getBillById(id);
      return AppSuccess<BillEntity>(model.toEntity());
    } catch (error) {
      return AppError<BillEntity>(
        AppFailure('Tagihan tidak ditemukan.', cause: error),
      );
    }
  }

  @override
  Future<AppResult<BillEntity>> addBill(BillEntity bill) async {
    try {
      final model = await _dataSource.addBill(BillModel.fromEntity(bill));
      return AppSuccess<BillEntity>(model.toEntity());
    } catch (error) {
      return AppError<BillEntity>(
        AppFailure('Gagal menambahkan tagihan.', cause: error),
      );
    }
  }

  @override
  Future<AppResult<BillEntity>> markBillPaid(
    String id,
    DateTime paidAt,
  ) async {
    try {
      final model = await _dataSource.markBillPaid(id, paidAt);
      return AppSuccess<BillEntity>(model.toEntity());
    } catch (error) {
      return AppError<BillEntity>(
        AppFailure('Gagal memperbarui status tagihan.', cause: error),
      );
    }
  }
}
