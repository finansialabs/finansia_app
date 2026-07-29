import '../../../../core/errors/app_failure.dart';
import '../../../../core/result/app_result.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../domain/entities/transaction_filter.dart';
import '../../domain/repositories/transaction_repository.dart';
import '../datasources/transaction_data_source.dart';

class TransactionRepositoryImpl implements TransactionRepository {
  const TransactionRepositoryImpl(this._dataSource);

  final TransactionDataSource _dataSource;

  @override
  Future<AppResult<List<TransactionEntity>>> getTransactions({
    required TransactionFilter filter,
    required int offset,
    required int limit,
  }) async {
    try {
      final models = await _dataSource.getTransactions();
      final query = filter.query.trim().toLowerCase();
      final startDate = filter.startDate;
      final endDate = filter.endDate;

      final filtered = models.where((model) {
        final matchesType = filter.type == null || model.type == filter.type;
        final matchesQuery = query.isEmpty ||
            model.title.toLowerCase().contains(query) ||
            model.category.toLowerCase().contains(query) ||
            model.sourceWallet.toLowerCase().contains(query) ||
            (model.destinationWallet?.toLowerCase().contains(query) ?? false);
        final matchesStart = startDate == null ||
            !model.date.isBefore(
              DateTime(startDate.year, startDate.month, startDate.day),
            );
        final matchesEnd = endDate == null ||
            model.date.isBefore(
              DateTime(endDate.year, endDate.month, endDate.day + 1),
            );
        return matchesType && matchesQuery && matchesStart && matchesEnd;
      }).toList()
        ..sort((a, b) => b.date.compareTo(a.date));

      if (offset >= filtered.length) {
        return const AppSuccess<List<TransactionEntity>>([]);
      }

      final end = (offset + limit).clamp(0, filtered.length).toInt();
      final page = filtered
          .sublist(offset, end)
          .map((model) => model.toEntity())
          .toList(growable: false);
      return AppSuccess<List<TransactionEntity>>(page);
    } catch (error) {
      return AppError<List<TransactionEntity>>(
        AppFailure('Gagal memuat riwayat transaksi.', cause: error),
      );
    }
  }

  @override
  Future<AppResult<TransactionEntity>> getTransactionById(String id) async {
    try {
      final model = await _dataSource.getTransactionById(id);
      return AppSuccess<TransactionEntity>(model.toEntity());
    } catch (error) {
      return AppError<TransactionEntity>(
        AppFailure('Transaksi tidak ditemukan.', cause: error),
      );
    }
  }
}
