import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/presentation/widgets/app_date_picker.dart';
import '../../../../shared/utils/date_formatter.dart';

class ExpenseForm extends StatefulWidget {
  const ExpenseForm({super.key});

  @override
  State<ExpenseForm> createState() => _ExpenseFormState();
}

class _ExpenseFormState extends State<ExpenseForm> {
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();
  final TextEditingController _customCategoryController =
      TextEditingController();

  String _selectedCategory = 'Makanan';
  String _selectedWallet = 'Dompet Utama';
  DateTime _selectedDate = DateTime.now();

  // Data Kategori
  final List<Map<String, dynamic>> _categories = [
    {
      'name': 'Makanan',
      'icon': Icons.restaurant_rounded,
      'color': AppColors.warning
    },
    {
      'name': 'Transport',
      'icon': Icons.directions_car_rounded,
      'color': AppColors.info
    },
    {
      'name': 'Belanja',
      'icon': Icons.shopping_bag_rounded,
      'color': AppColors.purple
    },
    {
      'name': 'Tagihan',
      'icon': Icons.receipt_long_rounded,
      'color': AppColors.error
    },
    {
      'name': 'Lainnya',
      'icon': Icons.more_horiz_rounded,
      'color': AppColors.neutral400
    },
  ];

  final List<String> _wallets = [
    'Dompet Utama',
    'Rekening BCA',
    'OVO',
    'Gopay'
  ];

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showAppDatePicker(
      context: context,
      initialDate: _selectedDate,
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    _customCategoryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          padding: EdgeInsets.zero,
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: IntrinsicHeight(
              child: Column(
                children: [
                  // 1. INPUT NOMINAL
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                    child: Center(
                      child: Column(
                        children: [
                          const Text(
                            'Nominal Pengeluaran',
                            style: TextStyle(
                                color: AppColors.glassWhite70,
                                fontSize: 14,
                                fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Text(
                                'Rp',
                                style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.glassWhite),
                              ),
                              const SizedBox(width: 8),
                              IntrinsicWidth(
                                child: TextField(
                                  controller: _amountController,
                                  keyboardType: TextInputType.number,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly
                                  ],
                                  style: const TextStyle(
                                      fontSize: 40,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.glassWhite),
                                  decoration: const InputDecoration(
                                    hintText: '0',
                                    hintStyle: TextStyle(
                                        color: AppColors.glassWhite70),
                                    border: InputBorder.none,
                                    isDense: true,
                                    contentPadding: EdgeInsets.zero,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),

                  Expanded(
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(24, 30, 24, 45),
                      decoration: BoxDecoration(
                        color: AppColors.background.withValues(alpha: 0.97),
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(40),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // 2. PILIH KATEGORI
                          const Text('Kategori',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 16),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: _categories.map((cat) {
                                final isSelected =
                                    _selectedCategory == cat['name'];
                                final Color catColor = cat['color'] as Color;
                                return GestureDetector(
                                  onTap: () => setState(
                                      () => _selectedCategory = cat['name']),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    margin: const EdgeInsets.only(right: 12),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 12),
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? catColor.withValues(alpha: 0.1)
                                          : AppColors.background,
                                      border: Border.all(
                                        color: isSelected
                                            ? catColor
                                            : AppColors.neutral200,
                                        width: isSelected ? 2 : 1,
                                      ),
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(cat['icon'],
                                            color: isSelected
                                                ? catColor
                                                : AppColors.neutral400,
                                            size: 20),
                                        const SizedBox(width: 8),
                                        Text(
                                          cat['name'],
                                          style: TextStyle(
                                            color: isSelected
                                                ? catColor
                                                : AppColors.neutral700,
                                            fontWeight: isSelected
                                                ? FontWeight.bold
                                                : FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),

                          AnimatedSize(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                            child: _selectedCategory == 'Lainnya'
                                ? Padding(
                                    padding: const EdgeInsets.only(top: 16),
                                    child: TextField(
                                      controller: _customCategoryController,
                                      decoration: InputDecoration(
                                        hintText: 'Tulis nama kategori baru...',
                                        hintStyle: const TextStyle(
                                            color: AppColors.neutral300),
                                        contentPadding:
                                            const EdgeInsets.symmetric(
                                                horizontal: 16, vertical: 16),
                                        border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(16),
                                            borderSide: const BorderSide(
                                                color: AppColors.neutral200)),
                                        enabledBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(16),
                                            borderSide: const BorderSide(
                                                color: AppColors.neutral200)),
                                        focusedBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(16),
                                            borderSide: const BorderSide(
                                                color: AppColors.primary,
                                                width: 2)),
                                        filled: true,
                                        fillColor: AppColors.background,
                                      ),
                                    ),
                                  )
                                : const SizedBox.shrink(),
                          ),

                          const SizedBox(height: 24),

                          // 3. SUMBER DANA
                          const Text('Sumber Dana',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          DropdownButtonFormField<String>(
                            initialValue: _selectedWallet,
                            icon: const Icon(Icons.keyboard_arrow_down_rounded,
                                color: AppColors.neutral400),
                            decoration: InputDecoration(
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 16),
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(16),
                                  borderSide: const BorderSide(
                                      color: AppColors.neutral200)),
                              enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(16),
                                  borderSide: const BorderSide(
                                      color: AppColors.neutral200)),
                              focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(16),
                                  borderSide: const BorderSide(
                                      color: AppColors.primary, width: 2)),
                              filled: true,
                              fillColor: AppColors.background,
                            ),
                            items: _wallets
                                .map((wallet) => DropdownMenuItem(
                                    value: wallet,
                                    child: Text(wallet,
                                        style: const TextStyle(
                                            fontWeight: FontWeight.w600))))
                                .toList(),
                            onChanged: (val) =>
                                setState(() => _selectedWallet = val!),
                          ),
                          const SizedBox(height: 24),

                          // 4. TANGGAL & CATATAN
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 1,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('Tanggal',
                                        style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold)),
                                    const SizedBox(height: 8),
                                    InkWell(
                                      onTap: () => _selectDate(context),
                                      borderRadius: BorderRadius.circular(16),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 12, vertical: 16),
                                        decoration: BoxDecoration(
                                          color: AppColors.background,
                                          border: Border.all(
                                              color: AppColors.neutral200),
                                          borderRadius:
                                              BorderRadius.circular(16),
                                        ),
                                        child: Row(
                                          children: [
                                            const Icon(
                                                Icons.calendar_today_rounded,
                                                color: AppColors.primary,
                                                size: 20),
                                            const SizedBox(width: 8),
                                            Expanded(
                                              child: Text(
                                                DateFormatter.shortDate(
                                                    _selectedDate),
                                                style: const TextStyle(
                                                    fontWeight:
                                                        FontWeight.w600),
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                flex: 2,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('Catatan',
                                        style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold)),
                                    const SizedBox(height: 8),
                                    TextField(
                                      controller: _noteController,
                                      decoration: InputDecoration(
                                        hintText: 'Cth: Makan Siang',
                                        hintStyle: const TextStyle(
                                            color: AppColors.neutral300),
                                        contentPadding:
                                            const EdgeInsets.symmetric(
                                                horizontal: 16, vertical: 16),
                                        border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(16),
                                            borderSide: const BorderSide(
                                                color: AppColors.neutral200)),
                                        enabledBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(16),
                                            borderSide: const BorderSide(
                                                color: AppColors.neutral200)),
                                        focusedBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(16),
                                            borderSide: const BorderSide(
                                                color: AppColors.primary,
                                                width: 2)),
                                        filled: true,
                                        fillColor: AppColors.background,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const Spacer(),
                          const SizedBox(height: 24),
                          SafeArea(
                            top: false,
                            child: SizedBox(
                              width: double.infinity,
                              height: 56,
                              child: ElevatedButton(
                                onPressed: () {
                                  // Logika Data
                                  // final cat = _selectedCategory == 'Lainnya' ? _customCategoryController.text : _selectedCategory;
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primary,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16)),
                                  elevation: 0,
                                ),
                                child: const Text('Simpan Transaksi',
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.glassWhite)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
