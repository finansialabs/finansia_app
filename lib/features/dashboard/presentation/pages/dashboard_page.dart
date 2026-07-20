import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/presentation/widgets/app_avatar.dart';
import '../widgets/header_balance_card.dart';
import '../widgets/promo_carousel.dart';
import '../widgets/quick_action_grid.dart';
import '../widgets/recent_transactions.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  // TODO(Fase 3): Ambil nama user dari state/profile user yang login.
  static const String _userName = 'BUDI SANTOSO';
  static const double _heroTopGap = 4;
  static const double _heroCardHeight = 112;
  static const double _sheetGap = 18;

  String _greetingFor(DateTime dateTime) {
    final hour = dateTime.hour;
    if (hour < 11) return 'Selamat Pagi,';
    if (hour < 15) return 'Selamat Siang,';
    if (hour < 18) return 'Selamat Sore,';
    return 'Selamat Malam,';
  }

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.paddingOf(context).top;
    final pinnedHeaderHeight = topPadding + 68;
    final greeting = _greetingFor(DateTime.now());

    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/backgrounds/bg_dashboard.png',
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
            ),
          ),
          Positioned(
            top: pinnedHeaderHeight,
            left: 0,
            right: 0,
            bottom: 0,
            child: NestedScrollView(
              physics: const ClampingScrollPhysics(),
              headerSliverBuilder: (context, innerBoxIsScrolled) {
                return const [
                  SliverToBoxAdapter(child: SizedBox(height: _heroTopGap)),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24),
                      child: SizedBox(
                        height: _heroCardHeight,
                        child: HeaderBalanceCard(),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(child: SizedBox(height: _sheetGap)),
                ];
              },
              body: const _DashboardClippedSheet(),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: _DashboardPinnedHeader(
              topPadding: topPadding,
              greeting: greeting,
              userName: _userName,
            ),
          ),
        ],
      ),
    );
  }
}

class _DashboardClippedSheet extends StatelessWidget {
  const _DashboardClippedSheet();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(
        top: Radius.circular(42),
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.background.withValues(alpha: 0.97),
          boxShadow: const [
            BoxShadow(
              color: Color(0x260F172A),
              blurRadius: 28,
              spreadRadius: 2,
              offset: Offset(0, -10),
            ),
          ],
        ),
        child: const CustomScrollView(
          physics: ClampingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(child: SizedBox(height: 30)),
            SliverToBoxAdapter(child: QuickActionGrid()),
            SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(child: PromoCarousel()),
            SliverToBoxAdapter(child: SizedBox(height: 32)),
            SliverToBoxAdapter(child: RecentTransactions()),
            SliverToBoxAdapter(child: SizedBox(height: 104)),
          ],
        ),
      ),
    );
  }
}

class _DashboardPinnedHeader extends StatelessWidget {
  const _DashboardPinnedHeader({
    required this.topPadding,
    required this.greeting,
    required this.userName,
  });

  final double topPadding;
  final String greeting;
  final String userName;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        image: const DecorationImage(
          image: AssetImage('assets/images/backgrounds/bg_dashboard.png'),
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryDark.withValues(alpha: 0.18),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(24, topPadding + 12, 24, 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => context.push('/profile'),
              child: Row(
                children: [
                  const AppAvatar(radius: 20, gender: UserGender.unknown),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        greeting,
                        style: const TextStyle(
                          color: AppColors.glassWhite,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 1),
                      Text(
                        userName,
                        style: const TextStyle(
                          color: AppColors.glassWhite,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            ClipOval(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.glassWhite.withValues(alpha: 0.24),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.glassWhite.withValues(alpha: 0.28),
                    ),
                  ),
                  child: const Icon(
                    Icons.notifications_none_rounded,
                    color: AppColors.glassWhite,
                    size: 22,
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
