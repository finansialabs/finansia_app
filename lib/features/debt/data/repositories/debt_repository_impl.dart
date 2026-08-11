import '../../../../core/errors/app_failure.dart';
import '../../../../core/result/app_result.dart';
import '../../domain/entities/debt_entity.dart';
import '../../domain/repositories/debt_repository.dart';
import '../datasources/debt_mock_datasource.dart';

class DebtRepositoryImpl implements DebtRepository {
  final DebtMockDataSource _dataSource;

  const DebtRepositoryImpl(this._dataSource);

  @override
  Future<AppResult<List<DebtEntity>>> getDebts() async {
    try {
      final debts = await _dataSource.getDebts();
      return AppSuccess(debts.map((model) => model.toEntity()).toList());
    } catch (e) {
      return AppError(AppFailure(e.toString()));
    }
  }

  @override
  Future<AppResult<DebtEntity>> getDebtById(String id) async {
    try {
      final debt = await _dataSource.getDebtById(id);
      return AppSuccess(debt.toEntity());
    } catch (e) {
      return AppError(AppFailure(e.toString()));
    }
  }

  @override
  Future<AppResult<DebtEntity>> addDebt(DebtEntity debt) async {
    try {
      final model = DebtModel.fromEntity(debt);
      final result = await _dataSource.addDebt(model);
      return AppSuccess(result.toEntity());
    } catch (e) {
      return AppError(AppFailure(e.toString()));
    }
  }

  @override
  Future<AppResult<DebtEntity>> updateDebt(DebtEntity debt) async {
    try {
      final model = DebtModel.fromEntity(debt);
      final result = await _dataSource.updateDebt(model);
      return AppSuccess(result.toEntity());
    } catch (e) {
      return AppError(AppFailure(e.toString()));
    }
  }

  @override
  Future<AppResult<void>> deleteDebt(String id) async {
    try {
      await _dataSource.deleteDebt(id);
      return const AppSuccess(null);
    } catch (e) {
      return AppError(AppFailure(e.toString()));
    }
  }

  @override
  Future<AppResult<DebtEntity>> markAsPaid(String id) async {
    try {
      final debt = await _dataSource.getDebtById(id);
      final updatedDebt = DebtModel(
        id: debt.id,
        name: debt.name,
        description: debt.description,
        amount: debt.amount,
        paidAmount: debt.amount,
        type: debt.type,
        status: DebtStatus.paid,
        createdAt: debt.createdAt,
        paidAt: DateTime.now(),
        creditorName: debt.creditorName,
        interestRate: debt.interestRate,
        installmentMonths: debt.installmentMonths,
      );
      final result = await _dataSource.updateDebt(updatedDebt);
      return AppSuccess(result.toEntity());
    } catch (e) {
      return AppError(AppFailure(e.toString()));
    }
  }

  @override
  Future<AppResult<List<DebtEntity>>> getOverdueDebts() async {
    try {
      final debts = await _dataSource.getOverdueDebts();
      return AppSuccess(debts.map((model) => model.toEntity()).toList());
    } catch (e) {
      return AppError(AppFailure(e.toString()));
    }
  }

  @override
  Future<AppResult<double>> getTotalDebt() async {
    try {
      final total = await _dataSource.getTotalDebt();
      return AppSuccess(total);
    } catch (e) {
      return AppError(AppFailure(e.toString()));
    }
  }

  @override
  Future<AppResult<double>> getTotalPaid() async {
    try {
      final total = await _dataSource.getTotalPaid();
      return AppSuccess(total);
    } catch (e) {
      return AppError(AppFailure(e.toString()));
    }
  }
}
