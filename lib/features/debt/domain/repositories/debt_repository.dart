import '../../../../core/result/app_result.dart';
import '../entities/debt_entity.dart';

abstract class DebtRepository {
  Future<AppResult<List<DebtEntity>>> getDebts();
  Future<AppResult<DebtEntity>> getDebtById(String id);
  Future<AppResult<DebtEntity>> addDebt(DebtEntity debt);
  Future<AppResult<DebtEntity>> updateDebt(DebtEntity debt);
  Future<AppResult<void>> deleteDebt(String id);
  Future<AppResult<DebtEntity>> markAsPaid(String id);
  Future<AppResult<List<DebtEntity>>> getOverdueDebts();
  Future<AppResult<double>> getTotalDebt();
  Future<AppResult<double>> getTotalPaid();
}
