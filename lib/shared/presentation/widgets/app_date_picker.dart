import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../utils/date_formatter.dart';
import 'app_glass_surface.dart';

Future<DateTime?> showAppDatePicker({
  required BuildContext context,
  required DateTime initialDate,
  DateTime? firstDate,
  DateTime? lastDate,
}) {
  return showDatePicker(
    context: context,
    initialDate: initialDate,
    firstDate: firstDate ?? DateTime(2000),
    lastDate: lastDate ?? DateTime(2101),
    builder: (context, child) {
      return Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(
            primary: AppColors.primary,
            onPrimary: AppColors.glassWhite,
            onSurface: AppColors.neutral900,
          ),
        ),
        child: child ?? const SizedBox.shrink(),
      );
    },
  );
}

Future<DateTimeRange?> showAppDateRangePicker({
  required BuildContext context,
  DateTimeRange? initialDateRange,
  DateTime? firstDate,
  DateTime? lastDate,
}) {
  return showModalBottomSheet<DateTimeRange>(
    context: context,
    backgroundColor: AppColors.background,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (context) => _AppDateRangePickerSheet(
      initialDateRange: initialDateRange,
      firstDate: firstDate,
      lastDate: lastDate,
    ),
  );
}

class _AppDateRangePickerSheet extends StatefulWidget {
  const _AppDateRangePickerSheet({
    required this.initialDateRange,
    required this.firstDate,
    required this.lastDate,
  });

  final DateTimeRange? initialDateRange;
  final DateTime? firstDate;
  final DateTime? lastDate;

  @override
  State<_AppDateRangePickerSheet> createState() =>
      _AppDateRangePickerSheetState();
}

class _AppDateRangePickerSheetState extends State<_AppDateRangePickerSheet> {
  late DateTime _startDate;
  late DateTime _endDate;

  @override
  void initState() {
    super.initState();

    final now = DateTime.now();
    _startDate =
        widget.initialDateRange?.start ?? DateTime(now.year, now.month, 1);
    _endDate = widget.initialDateRange?.end ?? now;
  }

  Future<void> _selectStartDate() async {
    final picked = await showAppDatePicker(
      context: context,
      initialDate: _startDate,
      firstDate: widget.firstDate,
      lastDate: _endDate,
    );

    if (!mounted || picked == null) return;

    setState(() {
      _startDate = picked;
    });
  }

  Future<void> _selectEndDate() async {
    final picked = await showAppDatePicker(
      context: context,
      initialDate: _endDate,
      firstDate: _startDate,
      lastDate: widget.lastDate,
    );

    if (!mounted || picked == null) return;

    setState(() {
      _endDate = picked;
    });
  }

  void _apply() {
    Navigator.of(context).pop(DateTimeRange(start: _startDate, end: _endDate));
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 18, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 44,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.neutral200,
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              'Filter Tanggal',
              style: TextStyle(
                color: AppColors.neutral900,
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 18),
            AppGlassSurface(
              level: AppGlassLevel.medium,
              padding: const EdgeInsets.all(16),
              radius: 22,
              blur: 14,
              color: AppColors.glassWhite.withValues(alpha: 0.72),
              borderColor: AppColors.glassWhite.withValues(alpha: 0.70),
              child: Row(
                children: [
                  Expanded(
                    child: _DateFieldButton(
                      label: 'Dari',
                      value: DateFormatter.shortDate(_startDate),
                      onTap: _selectStartDate,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _DateFieldButton(
                      label: 'Sampai',
                      value: DateFormatter.shortDate(_endDate),
                      onTap: _selectEndDate,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _apply,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.glassWhite,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  'Terapkan Filter',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DateFieldButton extends StatelessWidget {
  const _DateFieldButton({
    required this.label,
    required this.value,
    required this.onTap,
  });

  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: AppGlassSurface(
        level: AppGlassLevel.subtle,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        radius: 16,
        blur: 12,
        color: AppColors.glassWhite.withValues(alpha: 0.74),
        borderColor: AppColors.glassWhite.withValues(alpha: 0.72),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(
                color: AppColors.neutral500,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(
                  Icons.calendar_today_rounded,
                  color: AppColors.primary,
                  size: 18,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.neutral900,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
