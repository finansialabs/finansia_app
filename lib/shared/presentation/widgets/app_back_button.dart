import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class AppBackButton extends StatelessWidget {
  final bool light;
  final VoidCallback? onPressed;

  const AppBackButton({
    super.key,
    this.light = false,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final Color foregroundColor =
        light ? AppColors.glassWhite : AppColors.neutral900;
    final Color overlayColor = light
        ? AppColors.glassWhite.withValues(alpha: 0.16)
        : AppColors.neutral900.withValues(alpha: 0.08);

    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: IconButton(
        onPressed: onPressed ?? () => Navigator.of(context).maybePop(),
        style: IconButton.styleFrom(
          fixedSize: const Size.square(40),
          backgroundColor: AppColors.transparent,
          foregroundColor: foregroundColor,
          hoverColor: overlayColor,
          highlightColor: overlayColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: EdgeInsets.zero,
        ),
        icon: const Icon(
          Icons.arrow_back_rounded,
          size: 26,
        ),
      ),
    );
  }
}
