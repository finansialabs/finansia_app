import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/presentation/widgets/skeleton_shimmer.dart';

class DebtLoadingState extends StatelessWidget {
  const DebtLoadingState({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 112),
      itemCount: 5,
      itemBuilder: (context, index) => const Padding(
        padding: EdgeInsets.only(bottom: 12),
        child: CardSkeleton(height: 120),
      ),
    );
  }
}

class DebtEmptyState extends StatelessWidget {
  const DebtEmptyState({super.key, this.filtered = false});

  final bool filtered;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.receipt_long_rounded,
              size: 80,
              color: AppColors.neutral300,
            ),
            const SizedBox(height: 16),
            Text(
              filtered ? 'Tidak ada utang dalam filter ini' : 'Belum ada utang',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.neutral600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              filtered
                  ? 'Coba ubah filter untuk melihat utang lainnya'
                  : 'Tambahkan utang baru untuk mulai melacak',
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.neutral400,
              ),
              textAlign: TextAlign.center,
            ),
            if (!filtered) ...[
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: () {
                  // TODO: Navigate to add debt page
                },
                icon: const Icon(Icons.add_rounded),
                label: const Text('Tambah Utang'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class DebtErrorState extends StatelessWidget {
  const DebtErrorState({
    super.key,
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline_rounded,
              size: 80,
              color: AppColors.error,
            ),
            const SizedBox(height: 16),
            const Text(
              'Gagal Memuat Utang',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.neutral600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.neutral400,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Coba Lagi'),
            ),
          ],
        ),
      ),
    );
  }
}
