import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

enum AppGlassLevel {
  subtle,
  medium,
  prominent,
  chrome,
}

class AppGlassSurface extends StatelessWidget {
  const AppGlassSurface({
    required this.child,
    super.key,
    this.level = AppGlassLevel.medium,
    this.margin,
    this.padding,
    this.width,
    this.height,
    this.radius = 24,
    this.blur = 16,
    this.color,
    this.gradient,
    this.borderColor,
    this.borderWidth = 1,
    this.boxShadow,
    this.showSheen = true,
  });

  final Widget child;
  final AppGlassLevel level;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final double? width;
  final double? height;
  final double radius;
  final double blur;
  final Color? color;
  final Gradient? gradient;
  final Color? borderColor;
  final double borderWidth;
  final List<BoxShadow>? boxShadow;
  final bool showSheen;

  @override
  Widget build(BuildContext context) {
    final spec = _AppGlassSpec.fromLevel(level);
    final effectiveColor = color ?? spec.color;
    final effectiveBorderColor = borderColor ?? spec.borderColor;
    final effectiveBlur = blur == 16 ? spec.blur : blur;
    final effectiveShadow = boxShadow ?? spec.boxShadow;

    return Container(
      margin: margin,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        boxShadow: effectiveShadow,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: effectiveBlur,
            sigmaY: effectiveBlur,
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: gradient == null ? effectiveColor : null,
              gradient: gradient,
              borderRadius: BorderRadius.circular(radius),
            ),
            child: Stack(
              children: [
                if (showSheen)
                  Positioned.fill(
                    child: IgnorePointer(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(radius),
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              AppColors.glassWhite.withValues(
                                alpha: spec.topHighlightOpacity,
                              ),
                              AppColors.glassWhite.withValues(alpha: 0.03),
                              AppColors.glassWhite.withValues(alpha: 0.00),
                            ],
                            stops: const [0.0, 0.44, 1.0],
                          ),
                        ),
                      ),
                    ),
                  ),
                Positioned.fill(
                  child: IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(radius),
                        border: Border.all(
                          color: effectiveBorderColor,
                          width: borderWidth,
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned.fill(
                  child: IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(radius),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            AppColors.glassWhite.withValues(
                              alpha: spec.edgeOpacity,
                            ),
                            AppColors.transparent,
                            AppColors.neutral900.withValues(
                              alpha: spec.bottomShadeOpacity,
                            ),
                          ],
                          stops: const [0.0, 0.58, 1.0],
                        ),
                      ),
                    ),
                  ),
                ),
                Container(
                  width: width,
                  height: height,
                  padding: padding,
                  child: child,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AppGlassSpec {
  const _AppGlassSpec({
    required this.color,
    required this.borderColor,
    required this.blur,
    required this.boxShadow,
    required this.topHighlightOpacity,
    required this.edgeOpacity,
    required this.bottomShadeOpacity,
  });

  final Color color;
  final Color borderColor;
  final double blur;
  final List<BoxShadow> boxShadow;
  final double topHighlightOpacity;
  final double edgeOpacity;
  final double bottomShadeOpacity;

  factory _AppGlassSpec.fromLevel(AppGlassLevel level) {
    switch (level) {
      case AppGlassLevel.subtle:
        return _AppGlassSpec(
          color: AppColors.glassWhite.withValues(alpha: 0.76),
          borderColor: AppColors.glassWhite.withValues(alpha: 0.52),
          blur: 12,
          topHighlightOpacity: 0.22,
          edgeOpacity: 0.12,
          bottomShadeOpacity: 0.025,
          boxShadow: [
            BoxShadow(
              color: AppColors.neutral900.withValues(alpha: 0.035),
              blurRadius: 16,
              offset: const Offset(0, 8),
            ),
          ],
        );
      case AppGlassLevel.medium:
        return _AppGlassSpec(
          color: AppColors.glassWhite.withValues(alpha: 0.68),
          borderColor: AppColors.glassWhite.withValues(alpha: 0.58),
          blur: 16,
          topHighlightOpacity: 0.28,
          edgeOpacity: 0.16,
          bottomShadeOpacity: 0.035,
          boxShadow: [
            BoxShadow(
              color: AppColors.neutral900.withValues(alpha: 0.06),
              blurRadius: 22,
              offset: const Offset(0, 10),
            ),
          ],
        );
      case AppGlassLevel.prominent:
        return _AppGlassSpec(
          color: AppColors.glassWhite.withValues(alpha: 0.56),
          borderColor: AppColors.glassWhite.withValues(alpha: 0.64),
          blur: 20,
          topHighlightOpacity: 0.34,
          edgeOpacity: 0.20,
          bottomShadeOpacity: 0.055,
          boxShadow: [
            BoxShadow(
              color: AppColors.neutral900.withValues(alpha: 0.10),
              blurRadius: 30,
              offset: const Offset(0, 14),
            ),
          ],
        );
      case AppGlassLevel.chrome:
        return _AppGlassSpec(
          color: AppColors.glassWhite.withValues(alpha: 0.62),
          borderColor: AppColors.glassWhite.withValues(alpha: 0.68),
          blur: 18,
          topHighlightOpacity: 0.32,
          edgeOpacity: 0.22,
          bottomShadeOpacity: 0.030,
          boxShadow: [
            BoxShadow(
              color: AppColors.neutral900.withValues(alpha: 0.055),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        );
    }
  }
}
