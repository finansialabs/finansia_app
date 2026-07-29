import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/theme/app_colors.dart';

class WalletBrandMark extends StatelessWidget {
  const WalletBrandMark({
    required this.logoAsset,
    required this.fallbackIcon,
    super.key,
    this.width = 64,
    this.height = 40,
    this.padding = const EdgeInsets.all(7),
    this.radius = 12,
    this.backgroundColor,
    this.fallbackColor = AppColors.glassWhite,
    this.logoWidth = 52,
    this.logoHeight = 18,
  });

  final String? logoAsset;
  final IconData fallbackIcon;
  final double width;
  final double height;
  final EdgeInsetsGeometry padding;
  final double radius;
  final Color? backgroundColor;
  final Color fallbackColor;
  final double logoWidth;
  final double logoHeight;

  @override
  Widget build(BuildContext context) {
    final asset = logoAsset;

    return Container(
      width: width,
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor ??
            (asset == null ? AppColors.glassBorder : AppColors.transparent),
        borderRadius: BorderRadius.circular(radius),
      ),
      child: asset == null
          ? Icon(
              fallbackIcon,
              color: fallbackColor,
              size: height * 0.56,
            )
          : ClipRect(
              child: Center(
                child: SizedBox(
                  width: logoWidth,
                  height: logoHeight,
                  child: _LogoAsset(
                    asset: asset,
                    cacheWidth:
                        (logoWidth * MediaQuery.devicePixelRatioOf(context))
                            .ceil(),
                  ),
                ),
              ),
            ),
    );
  }
}

class _LogoAsset extends StatelessWidget {
  const _LogoAsset({required this.asset, required this.cacheWidth});

  final String asset;
  final int cacheWidth;

  @override
  Widget build(BuildContext context) {
    if (asset.toLowerCase().endsWith('.svg')) {
      return SvgPicture.asset(
        asset,
        fit: BoxFit.contain,
        alignment: Alignment.center,
      );
    }

    return Image.asset(
      asset,
      fit: BoxFit.contain,
      alignment: Alignment.center,
      cacheWidth: cacheWidth,
      filterQuality: FilterQuality.high,
      gaplessPlayback: true,
    );
  }
}
