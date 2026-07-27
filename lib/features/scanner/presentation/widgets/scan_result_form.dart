import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/utils/currency_formatter.dart';
import '../../data/models/scanner_result_data.dart';

class ScanResultForm extends StatelessWidget {
  final ScannerResultData initialData;

  const ScanResultForm({super.key, required this.initialData});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFieldLabel('Nama Merchant / Toko'),
        _buildTextField(initialData.merchantName, Icons.storefront_rounded),
        const SizedBox(height: 16),
        _buildFieldLabel('Total Belanja'),
        _buildTextField(
          CurrencyFormatter.rupiahInput(initialData.amount),
          Icons.monetization_on_rounded,
          isNumeric: true,
          prefixText: 'Rp ',
        ),
        const SizedBox(height: 16),
        _buildFieldLabel('Kategori Otomatis'),
        DropdownButtonFormField<String>(
          initialValue: initialData.category,
          icon: const Icon(Icons.keyboard_arrow_down_rounded,
              color: AppColors.neutral400),
          decoration: InputDecoration(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: AppColors.neutral200)),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: AppColors.neutral200)),
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide:
                    const BorderSide(color: AppColors.primary, width: 2)),
            filled: true,
            fillColor: AppColors.background,
          ),
          items: [
            'Makanan & Minuman',
            'Belanja Bulanan',
            'Transportasi',
            'Lainnya'
          ]
              .map((cat) => DropdownMenuItem(
                  value: cat,
                  child: Text(cat,
                      style: const TextStyle(fontWeight: FontWeight.w600))))
              .toList(),
          onChanged: (val) {},
        ),
        const SizedBox(height: 16),
        _buildFieldLabel('Tanggal Transaksi'),
        _buildTextField(
          "${initialData.date.day}/${initialData.date.month}/${initialData.date.year}",
          Icons.calendar_today_rounded,
        ),
        const SizedBox(height: 16),
        _buildFieldLabel('Catatan Tambahan (Opsional)'),
        _buildTextField(initialData.note, Icons.notes_rounded),
      ],
    );
  }

  Widget _buildFieldLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(label,
          style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColors.neutral900)),
    );
  }

  Widget _buildTextField(String initialVal, IconData icon,
      {bool isNumeric = false, String? prefixText}) {
    return TextFormField(
      initialValue: initialVal,
      keyboardType: isNumeric ? TextInputType.number : TextInputType.text,
      inputFormatters:
          isNumeric ? [FilteringTextInputFormatter.digitsOnly] : [],
      style: const TextStyle(
          fontWeight: FontWeight.w600, color: AppColors.neutral900),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: AppColors.primary, size: 20),
        prefixText: prefixText,
        prefixStyle: const TextStyle(
            fontWeight: FontWeight.bold, color: AppColors.neutral900),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: AppColors.neutral200)),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: AppColors.neutral200)),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: AppColors.primary, width: 2)),
        filled: true,
        fillColor: AppColors.background,
      ),
    );
  }
}
