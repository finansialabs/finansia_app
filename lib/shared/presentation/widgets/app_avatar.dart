import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/theme/app_colors.dart';

enum UserGender { male, female, unknown }

class AppAvatar extends StatelessWidget {
  final double radius;
  final UserGender gender;
  final String? imageUrl;

  const AppAvatar({
    super.key,
    this.radius = 24.0,
    this.gender = UserGender.unknown,
    this.imageUrl,
  });

  String get _assetPath {
    switch (gender) {
      case UserGender.male:
        return 'assets/images/avatars/avatar_male.svg';
      case UserGender.female:
        return 'assets/images/avatars/avatar_female.svg';
      case UserGender.unknown:
        return 'assets/images/avatars/avatar_default.svg';
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = radius * 2;

    return SizedBox.square(
      dimension: size,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          color: AppColors.neutral200,
          shape: BoxShape.circle,
        ),
        child: ClipOval(
          // TODO(Fase 3D): Tambahkan dukungan photo URL setelah dependency image resmi dipilih.
          child: SvgPicture.asset(
            _assetPath,
            width: size,
            height: size,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
