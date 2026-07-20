import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

/// [SHARED COMPONENT - SKELETON SHIMMER]
/// Komponen placeholder berwarna abu-abu tipis yang WAJIB dimunculkan menutupi
/// area angka atau daftar saat aplikasi memuat data asinkron atau saat internet terputus.
/// Ref: FIN-ADR-017, 03_CONSTRAINT_REGISTRY CONS-UX-002
class SkeletonShimmer extends StatefulWidget {
  final double width;
  final double height;
  final double borderRadius;
  final Widget? child;

  const SkeletonShimmer({
    super.key,
    this.width = double.infinity,
    this.height = 16,
    this.borderRadius = 8,
    this.child,
  });

  @override
  State<SkeletonShimmer> createState() => _SkeletonShimmerState();
}

class _SkeletonShimmerState extends State<SkeletonShimmer>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();

    _animation = Tween<double>(begin: -2, end: 2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            gradient: LinearGradient(
              begin: Alignment(_animation.value - 1, 0),
              end: Alignment(_animation.value + 1, 0),
              colors: const [
                AppColors.neutral200,
                AppColors.neutral100,
                AppColors.neutral200,
              ],
            ),
          ),
          child: widget.child,
        );
      },
    );
  }
}

/// [SHARED COMPONENT - TEXT SKELETON]
/// Placeholder skeleton untuk teks dengan berbagai ukuran.
class TextSkeleton extends StatelessWidget {
  final double width;
  final double fontSize;

  const TextSkeleton({
    super.key,
    this.width = 120,
    this.fontSize = 14,
  });

  @override
  Widget build(BuildContext context) {
    return SkeletonShimmer(
      width: width,
      height: fontSize + 4,
      borderRadius: 4,
    );
  }
}

/// [SHARED COMPONENT - CARD SKELETON]
/// Placeholder skeleton untuk kartu/box area.
class CardSkeleton extends StatelessWidget {
  final double? width;
  final double height;
  final double borderRadius;

  const CardSkeleton({
    super.key,
    this.width,
    this.height = 100,
    this.borderRadius = 12,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? double.infinity,
      height: height,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextSkeleton(width: 60, fontSize: 12),
          SizedBox(height: 12),
          TextSkeleton(width: 140, fontSize: 18),
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextSkeleton(width: 80, fontSize: 12),
              SkeletonShimmer(
                width: 60,
                height: 24,
                borderRadius: 12,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// [SHARED COMPONENT - LIST TILE SKELETON]
/// Placeholder skeleton untuk list item sederhana.
class ListTileSkeleton extends StatelessWidget {
  final bool showSubtitle;

  const ListTileSkeleton({
    super.key,
    this.showSubtitle = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Row(
        children: [
          const SkeletonShimmer(
            width: 48,
            height: 48,
            borderRadius: 24,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const TextSkeleton(width: 140, fontSize: 14),
                if (showSubtitle) ...[
                  const SizedBox(height: 6),
                  const TextSkeleton(width: 80, fontSize: 12),
                ],
              ],
            ),
          ),
          const TextSkeleton(width: 60, fontSize: 14),
        ],
      ),
    );
  }
}

/// [SHARED COMPONENT - BALANCE CARD SKELETON]
/// Placeholder skeleton khusus untuk area saldo/balance.
class BalanceCardSkeleton extends StatelessWidget {
  const BalanceCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.neutral800,
        borderRadius: BorderRadius.circular(28),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextSkeleton(width: 70, fontSize: 13),
          SizedBox(height: 12),
          TextSkeleton(width: 180, fontSize: 28),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextSkeleton(width: 100, fontSize: 12),
              SkeletonShimmer(
                width: 40,
                height: 40,
                borderRadius: 20,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
