import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class AppGlassIconButton extends StatelessWidget {
  const AppGlassIconButton({
    required this.tooltip,
    required this.icon,
    super.key,
    this.onPressed,
    this.iconColor = AppColors.glassWhite,
    this.size = 40,
    this.iconSize = 22,
  });

  final String tooltip;
  final IconData icon;
  final VoidCallback? onPressed;
  final Color iconColor;
  final double size;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: ClipOval(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: AppColors.glassWhite.withValues(alpha: 0.24),
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.glassWhite.withValues(alpha: 0.28),
              ),
            ),
            child: IconButton(
              onPressed: onPressed,
              padding: EdgeInsets.zero,
              disabledColor: iconColor,
              icon: Icon(
                icon,
                color: iconColor,
                size: iconSize,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
