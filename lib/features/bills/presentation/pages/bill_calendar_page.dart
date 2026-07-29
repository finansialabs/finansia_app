import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/presentation/widgets/app_back_button.dart';
import '../../../../shared/presentation/widgets/app_clipped_sheet.dart';
import '../../../../shared/presentation/widgets/app_main_page_header.dart';
import '../../../../shared/presentation/widgets/skeleton_shimmer.dart';
import '../../../../shared/utils/date_formatter.dart';
import '../../domain/entities/bill_entity.dart';
import '../bill_presenter.dart';
import '../providers/bills_controller.dart';
import '../providers/bills_state.dart';
import '../widgets/bill_card.dart';

class BillCalendarPage extends ConsumerStatefulWidget {
  const BillCalendarPage({super.key});

  @override
  ConsumerState<BillCalendarPage> createState() => _BillCalendarPageState();
}

class _BillCalendarPageState extends ConsumerState<BillCalendarPage> {
  late DateTime _visibleMonth;
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _visibleMonth = DateTime(now.year, now.month);
    _selectedDate = DateTime(now.year, now.month, now.day);
  }

  void _changeMonth(int offset) {
    setState(() {
      _visibleMonth = DateTime(
        _visibleMonth.year,
        _visibleMonth.month + offset,
      );
      _selectedDate = DateTime(
        _visibleMonth.year,
        _visibleMonth.month,
        1,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(billsControllerProvider);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: AppColors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: AppColors.transparent,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              const AppMainPageHeader(
                title: 'Kalender Tagihan',
                leading: AppBackButton(light: true),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: AppClippedSheet(
                  child: switch (state.status) {
                    BillsStatus.loading => const _CalendarLoading(),
                    BillsStatus.error => Center(
                        child: FilledButton.icon(
                          onPressed:
                              ref.read(billsControllerProvider.notifier).load,
                          icon: const Icon(Icons.refresh_rounded),
                          label: const Text('Coba Lagi'),
                        ),
                      ),
                    BillsStatus.empty || BillsStatus.data => _CalendarContent(
                        visibleMonth: _visibleMonth,
                        selectedDate: _selectedDate,
                        bills: state.bills,
                        onPreviousMonth: () => _changeMonth(-1),
                        onNextMonth: () => _changeMonth(1),
                        onDateSelected: (date) {
                          setState(() => _selectedDate = date);
                        },
                        onBillTap: (id) => context.push(
                          '/bills/detail',
                          extra: id,
                        ),
                      ),
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CalendarContent extends StatelessWidget {
  const _CalendarContent({
    required this.visibleMonth,
    required this.selectedDate,
    required this.bills,
    required this.onPreviousMonth,
    required this.onNextMonth,
    required this.onDateSelected,
    required this.onBillTap,
  });

  final DateTime visibleMonth;
  final DateTime selectedDate;
  final List<BillEntity> bills;
  final VoidCallback onPreviousMonth;
  final VoidCallback onNextMonth;
  final ValueChanged<DateTime> onDateSelected;
  final ValueChanged<String> onBillTap;

  @override
  Widget build(BuildContext context) {
    final selectedBills = bills
        .where((bill) => _isSameDay(bill.dueDate, selectedDate))
        .toList(growable: false);

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 26, 20, 112),
      children: [
        Row(
          children: [
            IconButton(
              tooltip: 'Bulan sebelumnya',
              onPressed: onPreviousMonth,
              icon: const Icon(Icons.chevron_left_rounded),
            ),
            Expanded(
              child: Text(
                _monthLabel(visibleMonth),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.neutral900,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            IconButton(
              tooltip: 'Bulan berikutnya',
              onPressed: onNextMonth,
              icon: const Icon(Icons.chevron_right_rounded),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min']
              .map(
                (day) => Expanded(
                  child: Text(
                    day,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppColors.neutral500,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 8),
        _MonthGrid(
          month: visibleMonth,
          selectedDate: selectedDate,
          bills: bills,
          onSelected: onDateSelected,
        ),
        const SizedBox(height: 28),
        Text(
          'Agenda ${DateFormatter.mediumDate(selectedDate)}',
          style: const TextStyle(
            color: AppColors.neutral900,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 14),
        if (selectedBills.isEmpty)
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.neutral50,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.neutral200),
            ),
            child: const Row(
              children: [
                Icon(Icons.event_available_rounded, color: AppColors.primary),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Tidak ada tagihan pada tanggal ini.',
                    style: TextStyle(
                      color: AppColors.neutral600,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          )
        else
          ...selectedBills.map(
            (bill) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: BillCard(
                bill: bill,
                now: DateTime.now(),
                onTap: () => onBillTap(bill.id),
              ),
            ),
          ),
      ],
    );
  }
}

class _MonthGrid extends StatelessWidget {
  const _MonthGrid({
    required this.month,
    required this.selectedDate,
    required this.bills,
    required this.onSelected,
  });

  final DateTime month;
  final DateTime selectedDate;
  final List<BillEntity> bills;
  final ValueChanged<DateTime> onSelected;

  @override
  Widget build(BuildContext context) {
    final firstDay = DateTime(month.year, month.month);
    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    final leadingSpaces = firstDay.weekday - 1;
    final cellCount = ((leadingSpaces + daysInMonth + 6) ~/ 7) * 7;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        mainAxisExtent: 48,
      ),
      itemCount: cellCount,
      itemBuilder: (context, index) {
        final day = index - leadingSpaces + 1;
        if (day < 1 || day > daysInMonth) return const SizedBox.shrink();
        final date = DateTime(month.year, month.month, day);
        final isSelected = _isSameDay(date, selectedDate);
        final billsOnDay = bills
            .where((bill) => _isSameDay(bill.dueDate, date))
            .toList(growable: false);
        final markerColor = billsOnDay.isEmpty
            ? AppColors.transparent
            : billStatusColor(billsOnDay.first.statusAt(DateTime.now()));

        return InkWell(
          onTap: () => onSelected(date),
          borderRadius: BorderRadius.circular(14),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 32,
                height: 30,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : AppColors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '$day',
                  style: TextStyle(
                    color: isSelected
                        ? AppColors.glassWhite
                        : AppColors.neutral800,
                    fontSize: 12,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ),
              Container(
                width: 5,
                height: 5,
                decoration: BoxDecoration(
                  color: markerColor,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CalendarLoading extends StatelessWidget {
  const _CalendarLoading();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(20, 26, 20, 0),
      child: Column(
        children: [
          SkeletonShimmer(height: 310, borderRadius: 18),
          SizedBox(height: 24),
          SkeletonShimmer(height: 106, borderRadius: 16),
        ],
      ),
    );
  }
}

bool _isSameDay(DateTime first, DateTime second) {
  return first.year == second.year &&
      first.month == second.month &&
      first.day == second.day;
}

String _monthLabel(DateTime date) {
  const months = [
    'Januari',
    'Februari',
    'Maret',
    'April',
    'Mei',
    'Juni',
    'Juli',
    'Agustus',
    'September',
    'Oktober',
    'November',
    'Desember',
  ];
  return '${months[date.month - 1]} ${date.year}';
}
