class CurrencyFormatter {
  /// Mengubah nilai double menjadi format Rupiah (Contoh: Rp 10.000.000)
  static String rupiah(double value) {
    String numStr = value.toStringAsFixed(0);
    String result = '';
    int count = 0;
    for (int i = numStr.length - 1; i >= 0; i--) {
      result = numStr[i] + result;
      count++;
      if (count % 3 == 0 && i > 0) {
        result = '.$result';
      }
    }
    return 'Rp $result';
  }
}
