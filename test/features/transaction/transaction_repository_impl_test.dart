import 'package:finansia_app/core/result/app_result.dart';
import 'package:finansia_app/features/transaction/data/datasources/transaction_mock_data_source.dart';
import 'package:finansia_app/features/transaction/data/repositories/transaction_repository_impl.dart';
import 'package:finansia_app/features/transaction/domain/entities/transaction_entity.dart';
import 'package:finansia_app/features/transaction/domain/entities/transaction_filter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late TransactionRepositoryImpl repository;

  setUp(() {
    repository = TransactionRepositoryImpl(TransactionMockDataSource());
  });

  group('TransactionRepositoryImpl', () {
    test('returns transactions in pages ordered from newest to oldest',
        () async {
      const filter = TransactionFilter();

      final firstResult = await repository.getTransactions(
        filter: filter,
        offset: 0,
        limit: 20,
      );
      final secondResult = await repository.getTransactions(
        filter: filter,
        offset: 20,
        limit: 20,
      );

      final firstPage =
          (firstResult as AppSuccess<List<TransactionEntity>>).data;
      final secondPage =
          (secondResult as AppSuccess<List<TransactionEntity>>).data;

      expect(firstPage, hasLength(20));
      expect(secondPage, hasLength(20));
      expect(
        firstPage.last.date.isBefore(secondPage.first.date) ||
            firstPage.last.date.isAtSameMomentAs(secondPage.first.date),
        isFalse,
      );
    });

    test('filters transactions by type', () async {
      const filter = TransactionFilter(type: TransactionType.income);

      final result = await repository.getTransactions(
        filter: filter,
        offset: 0,
        limit: 100,
      );
      final transactions = (result as AppSuccess<List<TransactionEntity>>).data;

      expect(transactions, isNotEmpty);
      expect(
        transactions.every(
          (transaction) => transaction.type == TransactionType.income,
        ),
        isTrue,
      );
    });

    test('searches transaction title without case sensitivity', () async {
      const filter = TransactionFilter(query: 'gaji bulanan');

      final result = await repository.getTransactions(
        filter: filter,
        offset: 0,
        limit: 100,
      );
      final transactions = (result as AppSuccess<List<TransactionEntity>>).data;

      expect(transactions, isNotEmpty);
      expect(
        transactions
            .every((transaction) => transaction.title == 'Gaji Bulanan'),
        isTrue,
      );
    });

    test('returns a transaction detail by id', () async {
      final result = await repository.getTransactionById('income-0');
      final transaction = (result as AppSuccess<TransactionEntity>).data;

      expect(transaction.id, 'income-0');
      expect(transaction.type, TransactionType.income);
      expect(transaction.title, 'Gaji Bulanan');
    });
  });
}
