import '../../data/models/scanner_result_data.dart';

ScannerResultData mockScannerResult() {
  return ScannerResultData(
    merchantName: 'Kopi Kenangan Senja',
    date: DateTime.now(),
    amount: 54000,
    category: 'Makanan & Minuman',
    note: 'Dideteksi otomatis oleh Finansia AI',
  );
}
