import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/result/app_result.dart';
import '../../data/datasources/debt_mock_datasource.dart';
import '../../data/repositories/debt_repository_impl.dart';
import '../../domain/entities/debt_entity.dart';
import '../../domain/usecases/get_debts.dart';
import 'debt_state.dart';

final debtMockDataSourceProvider = Provider<DebtMockDataSource>((ref) {
  return DebtMockDataSource();
});

final debtRepositoryProvider = Provider<DebtRepositoryImpl>((ref) {
  return DebtRepositoryImpl(ref.read(debtMockDataSourceProvider));
});

final getDebtsUseCaseProvider = Provider<GetDebts>((ref) {
  return GetDebts(ref.read(debtRepositoryProvider));
});

final debtControllerProvider =
    StateNotifierProvider<DebtController, DebtState>((ref) {
  return DebtController(
    getDebts: ref.read(getDebtsUseCaseProvider),
  );
});

class DebtController extends StateNotifier<DebtState> {
  final GetDebts _getDebts;

  DebtController({
    required GetDebts getDebts,
  })  : _getDebts = getDebts,
        super(const DebtState()) {
    load();
  }

  Future<void> load() async {
    state = state.copyWith(status: DebtStatusUI.loading);
    final result = await _getDebts();

    if (result is AppSuccess<List<DebtEntity>>) {
      state = state.copyWith(
        status: DebtStatusUI.data,
        debts: result.data,
      );
    } else {
      final failure = (result as AppError<List<DebtEntity>>).failure;
      state = state.copyWith(
        status: DebtStatusUI.error,
        errorMessage: failure.message,
      );
    }
  }

  void selectFilter(DebtFilter filter) {
    state = state.copyWith(filter: filter);
  }
}
