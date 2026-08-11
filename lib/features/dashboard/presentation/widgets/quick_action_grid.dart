import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../constants/dashboard_menu.dart';
import '../constants/dashboard_menu_item.dart';
import '../mock/mock_dashboard_preferences.dart';
import 'quick_action_bottom_sheet.dart';

enum QuickActionState { collapsed, expanded }

class QuickActionGrid extends StatefulWidget {
  const QuickActionGrid({super.key});

  @override
  State<QuickActionGrid> createState() => _QuickActionGridState();
}

class _QuickActionGridState extends State<QuickActionGrid> {
  QuickActionState _state = QuickActionState.collapsed;

  static const Map<QuickActionType, String> _actionRoutes = {
    QuickActionType.income: '/transaction',
    QuickActionType.expense: '/transaction',
    QuickActionType.transfer: '/transaction',
    QuickActionType.wallet: '/wallet',
    QuickActionType.kpr: '/kpr',
    QuickActionType.planning: '/planning',
    QuickActionType.scanner: '/scanner',
    QuickActionType.bill: '/bills',
    QuickActionType.report: '/analytics',
    QuickActionType.debt: '/debt',
    QuickActionType.profile: '/profile',
  };

  void _handleActionTap(QuickActionType type) {
    switch (type) {
      case QuickActionType.others:
        _showFullMenuBottomSheet();
        break;
      default:
        final route = _actionRoutes[type];
        if (route != null) {
          context.push(route);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Menu ${type.name} ditekan')),
          );
        }
    }
  }

  void _showFullMenuBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.transparent,
      builder: (context) => const QuickActionBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<DashboardMenuItem> userFavorites = mockFavoriteActionTypes
        .map((type) =>
            allFinansiaActions.firstWhere((action) => action.type == type))
        .toList();

    final bool isExpanded = _state == QuickActionState.expanded;

    final List<DashboardMenuItem> renderList = [];
    if (isExpanded) {
      renderList.addAll(userFavorites.take(7));
      renderList.add(
        const DashboardMenuItem(
          type: QuickActionType.others,
          icon: Icons.grid_view_rounded,
          label: 'Lainnya',
          color: AppColors.neutral600,
        ),
      );
    } else {
      renderList.addAll(userFavorites.take(4));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Aksi Cepat',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.neutral900,
                ),
              ),
              TextButton(
                onPressed: () {
                  setState(() {
                    _state = isExpanded
                        ? QuickActionState.collapsed
                        : QuickActionState.expanded;
                  });
                },
                child: Text(
                  isExpanded ? 'Sembunyikan' : 'Lihat Semua',
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: GridView.builder(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              childAspectRatio: 0.72,
              crossAxisSpacing: 16,
              mainAxisSpacing: 18,
            ),
            itemCount: renderList.length,
            itemBuilder: (context, index) {
              final item = renderList[index];
              return _buildActionIcon(item);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildActionIcon(DashboardMenuItem item) {
    final bool isSystemButton = item.type == QuickActionType.others;

    return GestureDetector(
      onTap: () => _handleActionTap(item.type),
      child: Container(
        color: AppColors.transparent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 64,
              width: 64,
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.neutral200),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.neutral900.withValues(alpha: 0.06),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: Icon(
                item.icon,
                color: isSystemButton ? AppColors.neutral500 : item.color,
                size: 32,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              item.label,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.neutral700,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
