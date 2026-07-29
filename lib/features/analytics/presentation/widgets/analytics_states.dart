import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/presentation/widgets/skeleton_shimmer.dart';

class AnalyticsLoadingContent extends StatelessWidget {
  const AnalyticsLoadingContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        SkeletonShimmer(height: 126, borderRadius: 28),
        SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: SkeletonShimmer(height: 96, borderRadius: 20)),
            SizedBox(width: 12),
            Expanded(child: SkeletonShimmer(height: 96, borderRadius: 20)),
          ],
        ),
        SizedBox(height: 16),
        SkeletonShimmer(height: 286, borderRadius: 22),
        SizedBox(height: 16),
        SkeletonShimmer(height: 210, borderRadius: 22),
      ],
    );
  }
}

class AnalyticsEmptyState extends StatelessWidget {
  const AnalyticsEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 72),
      child: Column(
        children: [
          Icon(
            Icons.query_stats_rounded,
            color: AppColors.glassWhite70,
            size: 64,
          ),
          SizedBox(height: 18),
          Text(
            'Belum ada data laporan',
            style: TextStyle(
              color: AppColors.glassWhite,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Catat transaksi untuk melihat analisis keuangan.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.glassWhite70,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class AnalyticsErrorState extends StatelessWidget {
  const AnalyticsErrorState({
    required this.message,
    required this.onRetry,
    super.key,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 72),
      child: Column(
        children: [
          const Icon(
            Icons.error_outline_rounded,
            color: AppColors.glassWhite70,
            size: 58,
          ),
          const SizedBox(height: 16),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.glassWhite,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh_rounded),
            label: const Text('Coba Lagi'),
          ),
        ],
      ),
    );
  }
}
