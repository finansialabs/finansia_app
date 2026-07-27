class DateFormatter {
  const DateFormatter._();

  static const List<String> _shortMonths = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'Mei',
    'Jun',
    'Jul',
    'Agu',
    'Sep',
    'Okt',
    'Nov',
    'Des',
  ];

  static String shortDate(DateTime value) {
    final day = value.day.toString().padLeft(2, '0');
    final month = value.month.toString().padLeft(2, '0');
    final year = value.year.toString();

    return '$day/$month/$year';
  }

  static String dateRange(DateTime start, DateTime end) {
    return '${shortDate(start)} - ${shortDate(end)}';
  }

  static String mediumDate(DateTime value) {
    return '${value.day} ${_shortMonths[value.month - 1]} ${value.year}';
  }
}
