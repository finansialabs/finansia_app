import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/presentation/widgets/app_back_button.dart';
import '../../../../shared/presentation/widgets/app_clipped_sheet.dart';
import '../../../../shared/presentation/widgets/app_date_picker.dart';
import '../../../../shared/presentation/widgets/app_main_page_header.dart';
import '../../../../shared/presentation/widgets/app_rupiah_amount_field.dart';
import '../../../../shared/utils/date_formatter.dart';
import '../../domain/entities/bill_entity.dart';
import '../bill_presenter.dart';
import '../providers/bills_controller.dart';

class AddBillPage extends ConsumerStatefulWidget {
  const AddBillPage({super.key});

  @override
  ConsumerState<AddBillPage> createState() => _AddBillPageState();
}

class _AddBillPageState extends ConsumerState<AddBillPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();

  BillCategory _category = BillCategory.utility;
  BillFrequency _frequency = BillFrequency.monthly;
  String _paymentWallet = _wallets.first;
  DateTime _dueDate = DateTime.now().add(const Duration(days: 1));
  bool _reminderEnabled = true;

  // TODO(Fase 3D): Replace mock options with active wallets from Wallet.
  static const _wallets = [
    'Dompet Utama',
    'BCA Tahapan',
    'GoPay',
    'Mandiri Visa',
  ];

  bool get _isValid {
    final amount = double.tryParse(_amountController.text.replaceAll('.', ''));
    return _nameController.text.trim().isNotEmpty &&
        amount != null &&
        amount > 0;
  }

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_handleInputChanged);
    _amountController.addListener(_handleInputChanged);
  }

  @override
  void dispose() {
    _nameController
      ..removeListener(_handleInputChanged)
      ..dispose();
    _amountController
      ..removeListener(_handleInputChanged)
      ..dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _handleInputChanged() => setState(() {});

  Future<void> _selectDueDate() async {
    final today = DateTime.now();
    final firstDate = DateTime(today.year, today.month, today.day);
    final picked = await showAppDatePicker(
      context: context,
      initialDate: _dueDate,
      firstDate: firstDate,
    );
    if (picked != null && mounted) setState(() => _dueDate = picked);
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false) || !_isValid) return;

    final bill = BillEntity(
      id: 'bill-${DateTime.now().microsecondsSinceEpoch}',
      name: _nameController.text.trim(),
      category: _category,
      amount: double.parse(_amountController.text.replaceAll('.', '')),
      dueDate: _dueDate,
      frequency: _frequency,
      paymentWallet: _paymentWallet,
      reminderEnabled: _reminderEnabled,
      note: _noteController.text.trim().isEmpty
          ? null
          : _noteController.text.trim(),
    );
    final success = await ref.read(billsControllerProvider.notifier).add(bill);
    if (!mounted) return;
    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tagihan berhasil ditambahkan.')),
      );
      context.pop(true);
      return;
    }
    final error = ref.read(billsControllerProvider).mutationError;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(error ?? 'Gagal menambahkan tagihan.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isSubmitting = ref.watch(
      billsControllerProvider.select((state) => state.isMutating),
    );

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
                title: 'Tambah Tagihan',
                leading: AppBackButton(light: true),
              ),
              const SizedBox(height: 10),
              const Text(
                'Nominal Tagihan',
                style: TextStyle(
                  color: AppColors.glassWhite70,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: AppRupiahAmountField(
                  controller: _amountController,
                  semanticLabel: 'Nominal tagihan',
                ),
              ),
              const SizedBox(height: 14),
              Expanded(
                child: AppClippedSheet(
                  child: Form(
                    key: _formKey,
                    child: ListView(
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      padding: const EdgeInsets.fromLTRB(24, 30, 24, 36),
                      children: [
                        const _FieldLabel('Nama Tagihan'),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _nameController,
                          maxLength: 40,
                          textInputAction: TextInputAction.next,
                          decoration: _inputDecoration(
                            hintText: 'Contoh: Internet Rumah',
                            icon: Icons.receipt_long_rounded,
                          ),
                          validator: (value) =>
                              value == null || value.trim().isEmpty
                                  ? 'Nama tagihan wajib diisi'
                                  : null,
                        ),
                        const SizedBox(height: 18),
                        const _FieldLabel('Kategori'),
                        const SizedBox(height: 8),
                        DropdownButtonFormField<BillCategory>(
                          initialValue: _category,
                          isExpanded: true,
                          decoration: _inputDecoration(
                            hintText: 'Pilih kategori',
                            icon: billCategoryIcon(_category),
                          ),
                          items: BillCategory.values
                              .map(
                                (category) => DropdownMenuItem(
                                  value: category,
                                  child: Text(category.label),
                                ),
                              )
                              .toList(),
                          onChanged: (value) {
                            if (value != null) {
                              setState(() => _category = value);
                            }
                          },
                        ),
                        const SizedBox(height: 18),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const _FieldLabel('Jatuh Tempo'),
                                  const SizedBox(height: 8),
                                  _DateField(
                                    date: _dueDate,
                                    onTap: _selectDueDate,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const _FieldLabel('Frekuensi'),
                                  const SizedBox(height: 8),
                                  DropdownButtonFormField<BillFrequency>(
                                    initialValue: _frequency,
                                    isExpanded: true,
                                    decoration: _inputDecoration(
                                      hintText: 'Siklus',
                                      icon: Icons.repeat_rounded,
                                      compact: true,
                                    ),
                                    items: BillFrequency.values
                                        .map(
                                          (frequency) => DropdownMenuItem(
                                            value: frequency,
                                            child: Text(
                                              frequency.label,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        )
                                        .toList(),
                                    onChanged: (value) {
                                      if (value != null) {
                                        setState(() => _frequency = value);
                                      }
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        const _FieldLabel('Dompet Pembayaran'),
                        const SizedBox(height: 8),
                        DropdownButtonFormField<String>(
                          initialValue: _paymentWallet,
                          isExpanded: true,
                          decoration: _inputDecoration(
                            hintText: 'Pilih dompet',
                            icon: Icons.account_balance_wallet_rounded,
                          ),
                          items: _wallets
                              .map(
                                (wallet) => DropdownMenuItem(
                                  value: wallet,
                                  child: Text(wallet),
                                ),
                              )
                              .toList(),
                          onChanged: (value) {
                            if (value != null) {
                              setState(() => _paymentWallet = value);
                            }
                          },
                        ),
                        const SizedBox(height: 18),
                        SwitchListTile.adaptive(
                          value: _reminderEnabled,
                          onChanged: (value) {
                            setState(() => _reminderEnabled = value);
                          },
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 4,
                          ),
                          activeTrackColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            side: const BorderSide(color: AppColors.neutral200),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          secondary: const Icon(
                            Icons.notifications_active_rounded,
                            color: AppColors.primary,
                          ),
                          title: const Text(
                            'Pengingat Tagihan',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                          subtitle: const Text('Ingatkan sebelum jatuh tempo'),
                        ),
                        const SizedBox(height: 18),
                        const _FieldLabel('Catatan'),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _noteController,
                          maxLength: 100,
                          minLines: 3,
                          maxLines: 4,
                          decoration: _inputDecoration(
                            hintText: 'Catatan tambahan (opsional)',
                            icon: Icons.notes_rounded,
                          ),
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          height: 52,
                          child: FilledButton.icon(
                            onPressed:
                                _isValid && !isSubmitting ? _submit : null,
                            icon: isSubmitting
                                ? const SizedBox.square(
                                    dimension: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: AppColors.glassWhite,
                                    ),
                                  )
                                : const Icon(Icons.save_rounded),
                            label: Text(
                              isSubmitting ? 'Menyimpan...' : 'Simpan Tagihan',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        color: AppColors.neutral900,
        fontSize: 14,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

class _DateField extends StatelessWidget {
  const _DateField({required this.date, required this.onTap});

  final DateTime date;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.neutral50,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          height: 56,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.neutral200),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.calendar_today_rounded,
                color: AppColors.primary,
                size: 19,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  DateFormatter.shortDate(date),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

InputDecoration _inputDecoration({
  required String hintText,
  required IconData icon,
  bool compact = false,
}) {
  final border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(16),
    borderSide: const BorderSide(color: AppColors.neutral200),
  );
  return InputDecoration(
    hintText: hintText,
    prefixIcon: Icon(icon, color: AppColors.neutral500, size: 21),
    filled: true,
    fillColor: AppColors.neutral50,
    contentPadding: EdgeInsets.symmetric(
      horizontal: compact ? 10 : 14,
      vertical: 16,
    ),
    border: border,
    enabledBorder: border,
    focusedBorder: border.copyWith(
      borderSide: const BorderSide(color: AppColors.primary, width: 2),
    ),
  );
}
