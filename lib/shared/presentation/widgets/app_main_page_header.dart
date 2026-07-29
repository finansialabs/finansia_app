import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class AppMainPageHeader extends StatelessWidget {
  const AppMainPageHeader({
    required this.title,
    super.key,
    this.leading,
    this.action,
    this.padding = const EdgeInsets.fromLTRB(24, 8, 24, 8),
  });

  final String title;
  final Widget? leading;
  final Widget? action;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: SizedBox(
        height: 40,
        child: Row(
          children: [
            if (leading != null) ...[
              leading!,
              const SizedBox(width: 12),
            ],
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.glassWhite,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            if (action != null) ...[
              const SizedBox(width: 12),
              action!,
            ],
          ],
        ),
      ),
    );
  }
}
