import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/theme/app_colors.dart';
import 'scanner_result_page.dart';

class ScannerCameraPage extends StatefulWidget {
  const ScannerCameraPage({super.key});

  @override
  State<ScannerCameraPage> createState() => _ScannerCameraPageState();
}

class _ScannerCameraPageState extends State<ScannerCameraPage> {
  // ✅ PENGAMANAN BUILDCONTEXT ASYNC GAP (100% BEBAS WARNING LINTER)
  Future<void> _simulateScanProcess() async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(
        child: CircularProgressIndicator(color: AppColors.primary),
      ),
    );

    await Future.delayed(const Duration(seconds: 2));

    // ✅ LINT FIX: Validasi lifecycle widget sebelum eksekusi Navigator
    if (!mounted) return;

    Navigator.of(context).pop(); // Tutup loading dialog
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const ScannerResultPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: AppColors.neutral900, // Warna dasar mock kamera
        body: Stack(
          fit: StackFit.expand,
          children: [
            // 1. ✅ UI REVISION: Mock Struk Belanja Full Layar (Agar struk panjang tidak terpotong)
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 40, vertical: 160),
              child: const Opacity(
                opacity: 0.15, // Efek watermark struk di background kamera
                child: Icon(
                  Icons.receipt_long_rounded,
                  color: Colors.white,
                  size: 240,
                ),
              ),
            ),

            // 2. ✅ UI REVISION: Bingkai Pembatas Hijau Tipis di Tepi Layar (Full Frame Boundary)
            Positioned.fill(
              child: Container(
                margin: const EdgeInsets.fromLTRB(24, 100, 24, 60),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: AppColors.primary, // Garis hijau finansia resmi
                    width: 2.0,
                  ),
                ),
              ),
            ),

            // 3. Tombol Kembali (Aman dari overlap status bar)
            Positioned(
              top: 56,
              left: 24,
              child: CircleAvatar(
                backgroundColor: Colors.black.withValues(alpha: 0.4),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new_rounded,
                      color: Colors.white, size: 18),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),

            // 4. Teks Instruksi Atas
            Positioned(
              top: 110,
              left: 24,
              right: 24,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Text(
                  "Pastikan seluruh bagian struk berada di dalam bingkai layar",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ),
            ),

            // 5. Tombol Shutter / Ambil Foto Kreatif
            Positioned(
              bottom: 100,
              left: 0,
              right: 0,
              child: Center(
                child: GestureDetector(
                  onTap: _simulateScanProcess,
                  child: Container(
                    height: 76,
                    width: 72,
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3),
                    ),
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
