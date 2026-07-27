class CurrencyFormatter {
  /// Nilai angka tanpa simbol dan separator untuk field input Rupiah.
  static String rupiahInput(double value) => value.toStringAsFixed(0);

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

  static String signedRupiah(double value, {required bool isPositive}) {
    final prefix = isPositive ? '+ ' : '- ';
    return '$prefix${rupiah(value.abs())}';
  }
}
