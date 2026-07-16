import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/presentation/widgets/app_back_button.dart';
import 'scanner_result_page.dart';

class ScannerCameraPage extends StatefulWidget {
  const ScannerCameraPage({super.key});

  @override
  State<ScannerCameraPage> createState() => _ScannerCameraPageState();
}

class _ScannerCameraPageState extends State<ScannerCameraPage> {
  Future<void> _simulateScanProcess() async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(
        child: CircularProgressIndicator(color: AppColors.primary),
      ),
    );

    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    Navigator.of(context).pop();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const ScannerResultPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: AppColors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: AppColors.neutral900,
        body: Stack(
          fit: StackFit.expand,
          children: [
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 40, vertical: 160),
              child: const Opacity(
                opacity: 0.15,
                child: Icon(
                  Icons.receipt_long_rounded,
                  color: AppColors.glassWhite,
                  size: 240,
                ),
              ),
            ),
            Positioned.fill(
              child: Container(
                margin: const EdgeInsets.fromLTRB(24, 100, 24, 60),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: AppColors.primary,
                    width: 2.0,
                  ),
                ),
              ),
            ),
            const Positioned(
              top: 56,
              left: 24,
              child: AppBackButton(light: true),
            ),
            Positioned(
              top: 110,
              left: 24,
              right: 24,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.transparent,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Text(
                  'Pastikan seluruh bagian struk berada di dalam bingkai layar',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.glassWhite70,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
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
                      border: Border.all(
                        color: AppColors.glassWhite,
                        width: 3,
                      ),
                    ),
                    child: Container(
                      decoration: const BoxDecoration(
                        color: AppColors.glassWhite,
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
