import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/theme/app_colors.dart';

class KprInputForm extends StatelessWidget {
  final TextEditingController hargaController;
  final TextEditingController bungaController;
  final double dpPersen;
  final ValueChanged<double> onDpChanged;
  final int tenorTahun;
  final ValueChanged<double> onTenorChanged;
  final VoidCallback onCalculate;

  const KprInputForm({
    super.key,
    required this.hargaController,
    required this.bungaController,
    required this.dpPersen,
    required this.onDpChanged,
    required this.tenorTahun,
    required this.onTenorChanged,
    required this.onCalculate,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Harga Properti',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        TextField(
          controller: hargaController,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: InputDecoration(
            prefixText: 'Rp ',
            hintText: 'Misal: 500000000',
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
            fillColor: Colors.white,
          ),
          onChanged: (_) => onCalculate(),
        ),
        const SizedBox(height: 24),

        // Slider Uang Muka (DP)
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Uang Muka (DP)',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            Text('${dpPersen.toInt()}%',
                style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary)),
          ],
        ),
        SliderTheme(
          data: SliderThemeData(
            activeTrackColor: AppColors.primary,
            inactiveTrackColor: AppColors.neutral200,
            thumbColor: AppColors.primary,
            overlayColor:
                AppColors.primary.withValues(alpha: 0.1), // ✅ API TERBARU
          ),
          child: Slider(
            value: dpPersen,
            min: 0,
            max: 100,
            divisions: 100,
            onChanged: (val) {
              onDpChanged(val);
              onCalculate();
            },
          ),
        ),
        const SizedBox(height: 16),

        // Slider Masa Pinjaman (Tenor)
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Tenor',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            Text('$tenorTahun Tahun',
                style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary)),
          ],
        ),
        SliderTheme(
          data: SliderThemeData(
            activeTrackColor: AppColors.primary,
            inactiveTrackColor: AppColors.neutral200,
            thumbColor: AppColors.primary,
            overlayColor:
                AppColors.primary.withValues(alpha: 0.1), // ✅ API TERBARU
          ),
          child: Slider(
            value: tenorTahun.toDouble(),
            min: 1,
            max: 20, // Limit hingga 20 tahun (240 Bulan)
            divisions: 19,
            onChanged: (val) {
              onTenorChanged(val);
              onCalculate();
            },
          ),
        ),
        const SizedBox(height: 16),

        // Suku Bunga Pertahun
        const Text('Suku Bunga per Tahun',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        TextField(
          controller: bungaController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            suffixText: '%',
            hintText: 'Misal: 5.0',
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
            fillColor: Colors.white,
          ),
          onChanged: (_) => onCalculate(),
        ),
      ],
    );
  }
}
