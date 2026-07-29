import 'transaction_entity.dart';

class TransactionFilter {
  const TransactionFilter({
    this.type,
    this.query = '',
    this.startDate,
    this.endDate,
  });

  final TransactionType? type;
  final String query;
  final DateTime? startDate;
  final DateTime? endDate;

  bool get hasDateRange => startDate != null && endDate != null;

  TransactionFilter copyWith({
    TransactionType? type,
    bool clearType = false,
    String? query,
    DateTime? startDate,
    DateTime? endDate,
    bool clearDateRange = false,
  }) {
    return TransactionFilter(
      type: clearType ? null : type ?? this.type,
      query: query ?? this.query,
      startDate: clearDateRange ? null : startDate ?? this.startDate,
      endDate: clearDateRange ? null : endDate ?? this.endDate,
    );
  }
}
