import 'package:flutter/material.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

import '../../../core/theme/app_colors.dart';

/// [SHARED COMPONENT - OFFLINE BANNER]
/// Pita peringatan melayang berwarna Merah/Hitam yang WAJIB muncul secara otomatis
/// di bagian bawah layar saat konektivitas internet hilang.
/// Ref: FIN-ADR-017, 03_CONSTRAINT_REGISTRY CONS-UX-002
class OfflineBanner extends StatelessWidget {
  const OfflineBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<ConnectivityResult>>(
      stream: Connectivity().onConnectivityChanged,
      builder: (context, snapshot) {
        final connectivityResults = snapshot.data ?? [ConnectivityResult.none];
        final isOffline =
            !connectivityResults.contains(ConnectivityResult.wifi) &&
                !connectivityResults.contains(ConnectivityResult.mobile) &&
                !connectivityResults.contains(ConnectivityResult.ethernet);

        if (isOffline) {
          return const _OfflineBannerContent();
        }
        return const SizedBox.shrink();
      },
    );
  }
}

class _OfflineBannerContent extends StatelessWidget {
  const _OfflineBannerContent();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFFDC2626), // Red-600
            Color(0xFF000000), // Black
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x40000000),
            blurRadius: 8,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: AppColors.glassWhite.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.wifi_off_rounded,
                color: AppColors.glassWhite,
                size: 18,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'Tidak ada koneksi internet',
              style: TextStyle(
                color: AppColors.glassWhite,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// [GLOBAL OVERLAY MIXIN]
/// Mixin untuk menambahkan offline banner detection ke page manapun.
/// Gunakan dengan: class MyPage extends StatelessWidget with OfflineBannerMixin
mixin OfflineBannerMixin<T extends StatefulWidget> on State<T> {
  bool get showOfflineBanner => true;

  @override
  Widget build(BuildContext context) {
    final content = buildContent(context);

    if (!showOfflineBanner) return content;

    return Stack(
      children: [
        content,
        const Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: OfflineBanner(),
        ),
      ],
    );
  }

  Widget buildContent(BuildContext context);
}
