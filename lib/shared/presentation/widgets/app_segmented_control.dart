import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import 'app_glass_surface.dart';

class AppPillTabBar extends StatelessWidget {
  const AppPillTabBar({
    required this.tabs,
    super.key,
    this.margin = const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
  });

  final List<Widget> tabs;
  final EdgeInsetsGeometry margin;

  @override
  Widget build(BuildContext context) {
    return AppGlassSurface(
      level: AppGlassLevel.chrome,
      margin: margin,
      radius: 30,
      blur: 14,
      padding: EdgeInsets.zero,
      color: AppColors.glassWhite.withValues(alpha: 0.62),
      borderColor: AppColors.glassWhite.withValues(alpha: 0.60),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: TabBar(
          indicatorSize: TabBarIndicatorSize.tab,
          splashBorderRadius: BorderRadius.circular(30),
          overlayColor: WidgetStateProperty.all(
            AppColors.primary.withValues(alpha: 0.08),
          ),
          indicator: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: AppColors.primary,
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.2),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          labelColor: AppColors.glassWhite,
          unselectedLabelColor: AppColors.textSecondary,
          labelStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
          unselectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
          dividerColor: AppColors.transparent,
          tabs: tabs,
        ),
      ),
    );
  }
}

class AppSegmentedControl<T> extends StatelessWidget {
  const AppSegmentedControl({
    required this.items,
    required this.selectedValue,
    required this.onChanged,
    super.key,
  });

  final List<AppSegmentedControlItem<T>> items;
  final T? selectedValue;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const SizedBox.shrink();
    }

    final selectedIndex =
        items.indexWhere((item) => item.value == selectedValue);
    return AppGlassSurface(
      level: AppGlassLevel.chrome,
      height: 44,
      radius: 30,
      blur: 14,
      padding: EdgeInsets.zero,
      color: AppColors.glassWhite.withValues(alpha: 0.62),
      borderColor: AppColors.glassWhite.withValues(alpha: 0.60),
      child: LayoutBuilder(
        builder: (context, constraints) {
          const inset = 4.0;
          final availableWidth = constraints.maxWidth - (inset * 2);
          final segmentWidth = availableWidth / items.length;

          return Stack(
            children: [
              if (selectedIndex >= 0)
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  left: inset + (segmentWidth * selectedIndex),
                  top: inset,
                  bottom: inset,
                  width: segmentWidth,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.2),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                  ),
                ),
              Row(
                children: items.map((item) {
                  final isSelected = selectedValue == item.value;

                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(inset),
                      child: InkWell(
                        onTap: () => onChanged(item.value),
                        borderRadius: BorderRadius.circular(30),
                        child: Center(
                          child: AnimatedDefaultTextStyle(
                            duration: const Duration(milliseconds: 160),
                            curve: Curves.easeOut,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: isSelected
                                  ? AppColors.glassWhite
                                  : AppColors.textSecondary,
                              fontSize: 13,
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.w600,
                            ),
                            child: Text(item.label),
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          );
        },
      ),
    );
  }
}

class AppSegmentedControlItem<T> {
  const AppSegmentedControlItem({
    required this.value,
    required this.label,
  });

  final T value;
  final String label;
}
