import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/models/scanner_result_data.dart';
import '../widgets/scan_result_form.dart';

class ScannerResultPage extends StatelessWidget {
  const ScannerResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock Data dari AI OCR
    final ScannerResultData mockData = ScannerResultData(
      merchantName: 'Kopi Kenangan Senja',
      date: DateTime.now(),
      amount: 54000,
      category: 'Makanan & Minuman',
      note: 'Dideteksi otomatis oleh Finansia AI',
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppColors.neutral900),
        title: const Text(
          'Review Transaksi AI',
          style: TextStyle(
              color: AppColors.neutral900,
              fontSize: 18,
              fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.green
                          .withValues(alpha: 0.1), // ✅ Flutter Stable API
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                          color: Colors.green.withValues(alpha: 0.3)),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.check_circle_rounded, color: Colors.green),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            "AI Berhasil membaca struk! Silakan periksa dan konfirmasi data di bawah ini.",
                            style: TextStyle(
                                color: Colors.green,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                height: 1.4),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  ScanResultForm(initialData: mockData),
                ],
              ),
            ),
          ),

          // Tombol Konfirmasi Simpan
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 20,
                    offset: const Offset(0, -5))
              ],
            ),
            child: SafeArea(
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    // Cukup pop until beranda (karena sudah ditumpuk ScannerCameraPage)
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                    elevation: 0,
                  ),
                  child: const Text('Konfirmasi Transaksi',
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
