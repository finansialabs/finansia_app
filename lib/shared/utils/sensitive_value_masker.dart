class SensitiveValueMasker {
  SensitiveValueMasker._();

  static final RegExp _digitPattern = RegExp(r'\d');

  /// Replaces every digit while preserving currency labels and separators.
  static String digits(String value, {String maskCharacter = '*'}) {
    assert(maskCharacter.length == 1);
    return value.replaceAll(_digitPattern, maskCharacter);
  }

  /// Masks all digits and removes separators within the numeric portion.
  static String compactDigits(String value, {String maskCharacter = '*'}) {
    assert(maskCharacter.length == 1);

    final matches = _digitPattern.allMatches(value).toList();
    if (matches.isEmpty) return value;

    final firstDigit = matches.first.start;
    final lastDigit = matches.last.end;
    final mask = List.filled(matches.length, maskCharacter).join();

    return '${value.substring(0, firstDigit)}$mask${value.substring(lastDigit)}';
  }
}
