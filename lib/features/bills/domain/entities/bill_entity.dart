enum BillFrequency { weekly, monthly, yearly }

extension BillFrequencyLabel on BillFrequency {
  String get label => switch (this) {
        BillFrequency.weekly => 'Mingguan',
        BillFrequency.monthly => 'Bulanan',
        BillFrequency.yearly => 'Tahunan',
      };
}

enum BillCategory {
  housing,
  subscription,
  utility,
  education,
  insurance,
  other
}

extension BillCategoryLabel on BillCategory {
  String get label => switch (this) {
        BillCategory.housing => 'Hunian',
        BillCategory.subscription => 'Langganan',
        BillCategory.utility => 'Utilitas',
        BillCategory.education => 'Pendidikan',
        BillCategory.insurance => 'Asuransi',
        BillCategory.other => 'Lainnya',
      };
}

enum BillStatus { scheduled, dueSoon, overdue, paid }

extension BillStatusLabel on BillStatus {
  String get label => switch (this) {
        BillStatus.scheduled => 'Terjadwal',
        BillStatus.dueSoon => 'Segera Jatuh Tempo',
        BillStatus.overdue => 'Terlambat',
        BillStatus.paid => 'Lunas',
      };
}

class BillEntity {
  const BillEntity({
    required this.id,
    required this.name,
    required this.category,
    required this.amount,
    required this.dueDate,
    required this.frequency,
    required this.paymentWallet,
    required this.reminderEnabled,
    this.note,
    this.paidAt,
  });

  final String id;
  final String name;
  final BillCategory category;
  final double amount;
  final DateTime dueDate;
  final BillFrequency frequency;
  final String paymentWallet;
  final bool reminderEnabled;
  final String? note;
  final DateTime? paidAt;

  BillStatus statusAt(DateTime now) {
    if (paidAt != null) return BillStatus.paid;

    final today = DateTime(now.year, now.month, now.day);
    final due = DateTime(dueDate.year, dueDate.month, dueDate.day);
    final daysUntilDue = due.difference(today).inDays;
    if (daysUntilDue < 0) return BillStatus.overdue;
    if (daysUntilDue <= 3) return BillStatus.dueSoon;
    return BillStatus.scheduled;
  }

  BillEntity copyWith({
    String? id,
    String? name,
    BillCategory? category,
    double? amount,
    DateTime? dueDate,
    BillFrequency? frequency,
    String? paymentWallet,
    bool? reminderEnabled,
    String? note,
    DateTime? paidAt,
    bool clearNote = false,
    bool clearPaidAt = false,
  }) {
    return BillEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      amount: amount ?? this.amount,
      dueDate: dueDate ?? this.dueDate,
      frequency: frequency ?? this.frequency,
      paymentWallet: paymentWallet ?? this.paymentWallet,
      reminderEnabled: reminderEnabled ?? this.reminderEnabled,
      note: clearNote ? null : note ?? this.note,
      paidAt: clearPaidAt ? null : paidAt ?? this.paidAt,
    );
  }
}
