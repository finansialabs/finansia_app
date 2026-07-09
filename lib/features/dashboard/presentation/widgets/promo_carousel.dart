import 'dart:async';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class PromoCarousel extends StatefulWidget {
  const PromoCarousel({super.key});

  @override
  State<PromoCarousel> createState() => _PromoCarouselState();
}

class _PromoCarouselState extends State<PromoCarousel> {
  final PageController _pageController = PageController();
  int _currentBannerIndex = 0;
  Timer? _carouselTimer;

  final List<String> _banners = [
    'assets/images/banners/banner_ai_scanner.png',
    'assets/images/banners/banner_planning.png',
    'assets/images/banners/banner_ads.png', // Index 2: Slot khusus Iklan
    'assets/images/banners/banner_notifications.png',
    'assets/images/banners/banner_premium.png',
  ];

  @override
  void initState() {
    super.initState();
    _carouselTimer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
      if (_pageController.hasClients) {
        int nextPage = _currentBannerIndex + 1;
        if (nextPage >= _banners.length) nextPage = 0;
        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 600),
          curve: Curves.fastOutSlowIn,
        );
      }
    });
  }

  @override
  void dispose() {
    _carouselTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  // ✅ KUNCI FIX: Widget universal untuk merakit banner (Sangat Bersih)
  Widget _buildBannerItem(int index) {
    final bool isAds = index == 2; // Deteksi slot iklan

    return Container(
      // 1. Fondasi Dasar: Memaksa background abu-abu merentang 100% mengisi penuh area Carousel
      width: double.infinity,
      height: double.infinity,
      color: AppColors.neutral200,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // 2. Gambar Promosi / Iklan
          Image.asset(
            _banners[index],
            fit: BoxFit
                .cover, // Akan meregang proporsional menutupi area abu-abu
            errorBuilder: (context, error, stackTrace) {
              // Jika gambar belum ada, cukup tampilkan Ikon saja di tengah.
              // (Background abu-abu sudah di-handle oleh Container Induk di atas).
              return const Center(
                child: Icon(Icons.image_not_supported_rounded,
                    color: AppColors.neutral400, size: 32),
              );
            },
          ),

          // 3. Lencana Ads (Hanya muncul jika di slot index ke-2)
          if (isAds)
            Positioned(
              top: 8,
              right: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  'Ad',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: AspectRatio(
            aspectRatio: 2.1,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.neutral900.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: (index) =>
                      setState(() => _currentBannerIndex = index),
                  itemCount: _banners.length,
                  itemBuilder: (context, index) {
                    // Cukup panggil fungsi pembantu di sini
                    return _buildBannerItem(index);
                  },
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            _banners.length,
            (index) => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              height: 6,
              width: _currentBannerIndex == index ? 24 : 6,
              decoration: BoxDecoration(
                color: _currentBannerIndex == index
                    ? AppColors.primary
                    : AppColors.neutral300,
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
