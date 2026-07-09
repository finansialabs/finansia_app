class ScannerResultData {
  final String merchantName;
  final DateTime date;
  final double amount;
  final String category;
  final String note;

  const ScannerResultData({
    required this.merchantName,
    required this.date,
    required this.amount,
    required this.category,
    required this.note,
  });
}
