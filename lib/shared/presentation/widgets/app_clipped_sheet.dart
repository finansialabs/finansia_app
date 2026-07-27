import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class AppClippedSheet extends StatelessWidget {
  const AppClippedSheet({
    required this.child,
    super.key,
    this.radius = 40,
    this.color,
    this.boxShadow = const [],
  });

  final Widget child;
  final double radius;
  final Color? color;
  final List<BoxShadow> boxShadow;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.vertical(
      top: Radius.circular(radius),
    );

    return ClipRRect(
      borderRadius: borderRadius,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color ?? AppColors.background.withValues(alpha: 0.97),
          borderRadius: borderRadius,
          boxShadow: boxShadow,
        ),
        child: child,
      ),
    );
  }
}
