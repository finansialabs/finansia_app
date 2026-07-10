import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../core/theme/app_colors.dart';

// ✅ Siap untuk Fase 3, aman dari typo String
enum UserGender { male, female, unknown }

class AppAvatar extends StatelessWidget {
  final double radius;
  final UserGender gender;
  final String? imageUrl; // Persiapan untuk ditarik dari Supabase

  const AppAvatar({
    super.key,
    this.radius = 24.0,
    this.gender = UserGender.unknown,
    this.imageUrl,
  });

  // ✅ Logika pemilihan aset disembunyikan di dalam komponen
  String get _assetPath {
    switch (gender) {
      case UserGender.male:
        return 'assets/images/avatars/avatar_male.svg';
      case UserGender.female:
        return 'assets/images/avatars/avatar_female.svg';
      case UserGender.unknown:
      default:
        return 'assets/images/avatars/avatar_default.svg';
    }
  }

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: AppColors.neutral200,
      child: ClipOval(
        // TODO(Fase 3): Tambahkan logika if (imageUrl != null) CachedNetworkImage(...)
        child: SvgPicture.asset(
          _assetPath,
          width: radius * 2,
          height: radius * 2,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
