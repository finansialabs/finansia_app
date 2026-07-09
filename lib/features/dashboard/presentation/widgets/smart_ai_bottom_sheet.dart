import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../scanner/presentation/pages/scanner_camera_page.dart'; // ✅ Import halaman kamera Scanner

class SmartAIBottomSheet extends StatelessWidget {
  const SmartAIBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ Mengambil ukuran padding sistem (System Bottom Navigation Bar)
    final double systemBottomPadding = MediaQuery.paddingOf(context).bottom;

    return Padding(
      // ✅ Menambahkan padding sistem ke padding dasar agar UI tidak tertutup
      padding:
          EdgeInsets.fromLTRB(24.0, 24.0, 24.0, 24.0 + systemBottomPadding),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(bottom: 24),
            decoration: BoxDecoration(
              color: AppColors.neutral300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Text(
            "Asisten Input Hybrid AI",
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.neutral900,
                ),
          ),
          const SizedBox(height: 8),
          const Text(
            "Pilih metode pemindaian transaksi instan Anda.",
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
          ),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildAIButton(
                icon: Icons.document_scanner_rounded,
                label: "Pindai Struk (OCR)",
                onTap: () {
                  // ✅ Logika Navigasi Terintegrasi
                  Navigator.pop(context); // 1. Tutup bottom sheet
                  Navigator.push(
                    // 2. Buka layar simulasi kamera
                    context,
                    MaterialPageRoute(
                        builder: (context) => const ScannerCameraPage()),
                  );
                },
              ),
              _buildAIButton(
                icon: Icons.mic_rounded,
                label: "Input Suara",
                onTap: () => Navigator.pop(context), // TODO: Modul Input Suara
              ),
            ],
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildAIButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppColors.primary, size: 32),
          ),
          const SizedBox(height: 12),
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: AppColors.neutral800,
              fontSize: 14,
            ),
          )
        ],
      ),
    );
  }
}
