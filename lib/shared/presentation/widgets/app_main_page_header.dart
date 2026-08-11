import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import 'app_back_button.dart';

enum AppPageHeaderLayout { main, detail }

class AppMainPageHeader extends StatelessWidget {
  const AppMainPageHeader({
    required this.title,
    super.key,
    this.action,
    this.padding = const EdgeInsets.fromLTRB(24, 8, 24, 8),
    this.foregroundColor = AppColors.glassWhite,
  })  : layout = AppPageHeaderLayout.main,
        leading = null,
        detailSideWidth = 40;

  const AppMainPageHeader.detail({
    required this.title,
    super.key,
    this.action,
    Widget? leading,
    this.padding = const EdgeInsets.fromLTRB(24, 8, 24, 8),
    this.foregroundColor = AppColors.glassWhite,
    this.detailSideWidth = 40,
  })  : layout = AppPageHeaderLayout.detail,
        leading = leading ?? const AppBackButton(light: true);

  final String title;
  final AppPageHeaderLayout layout;
  final Widget? leading;
  final Widget? action;
  final EdgeInsetsGeometry padding;
  final Color foregroundColor;
  final double detailSideWidth;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: SizedBox(
        height: 40,
        child: layout == AppPageHeaderLayout.main
            ? _MainHeaderContent(
                title: title,
                action: action,
                foregroundColor: foregroundColor,
              )
            : _DetailHeaderContent(
                title: title,
                leading: leading!,
                action: action,
                foregroundColor: foregroundColor,
                sideWidth: detailSideWidth,
              ),
      ),
    );
  }
}

class _MainHeaderContent extends StatelessWidget {
  const _MainHeaderContent({
    required this.title,
    required this.foregroundColor,
    this.action,
  });

  final String title;
  final Widget? action;
  final Color foregroundColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _HeaderTitle(
            title: title,
            color: foregroundColor,
            alignment: TextAlign.left,
          ),
        ),
        if (action != null) ...[
          const SizedBox(width: 12),
          action!,
        ],
      ],
    );
  }
}

class _DetailHeaderContent extends StatelessWidget {
  const _DetailHeaderContent({
    required this.title,
    required this.leading,
    required this.foregroundColor,
    required this.sideWidth,
    this.action,
  });

  final String title;
  final Widget leading;
  final Widget? action;
  final Color foregroundColor;
  final double sideWidth;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Positioned(
          left: sideWidth + 12,
          right: sideWidth + 12,
          top: 0,
          bottom: 0,
          child: Center(
            child: _HeaderTitle(
              title: title,
              color: foregroundColor,
              alignment: TextAlign.center,
            ),
          ),
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: SizedBox(
            width: sideWidth,
            child: Align(alignment: Alignment.centerLeft, child: leading),
          ),
        ),
        if (action != null)
          Align(
            alignment: Alignment.centerRight,
            child: SizedBox(
              width: sideWidth,
              child: Align(alignment: Alignment.centerRight, child: action),
            ),
          ),
      ],
    );
  }
}

class _HeaderTitle extends StatelessWidget {
  const _HeaderTitle({
    required this.title,
    required this.color,
    required this.alignment,
  });

  final String title;
  final Color color;
  final TextAlign alignment;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      textAlign: alignment,
      style: TextStyle(
        color: color,
        fontSize: 20,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}
