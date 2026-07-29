import '../models/transaction_model.dart';

abstract interface class TransactionDataSource {
  Future<List<TransactionModel>> getTransactions();

  Future<TransactionModel> getTransactionById(String id);
}
