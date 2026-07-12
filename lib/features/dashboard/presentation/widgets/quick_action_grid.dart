import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../constants/dashboard_menu_item.dart';
import '../constants/dashboard_menu.dart';
import '../mock/mock_dashboard_preferences.dart';
import 'quick_action_bottom_sheet.dart';
import '../../../kpr/presentation/pages/kpr_calculator_page.dart';

enum QuickActionState { collapsed, expanded }

class QuickActionGrid extends StatefulWidget {
  const QuickActionGrid({super.key});

  @override
  State<QuickActionGrid> createState() => _QuickActionGridState();
}

class _QuickActionGridState extends State<QuickActionGrid> {
  QuickActionState _state = QuickActionState.collapsed;

  void _handleActionTap(QuickActionType type) {
    switch (type) {
      case QuickActionType.kpr:
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => const KprCalculatorPage()));
        break;
      case QuickActionType.others:
        _showFullMenuBottomSheet();
        break;
      default:
        // TODO(Fase 3): Navigasi ke modul sesuai rute resmi type
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Menu ${type.name} ditekan')));
    }
  }

  void _showFullMenuBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const QuickActionBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    // ✅ Memetakan tipe favorit ke data UI lengkap (Master Menu)
    final List<DashboardMenuItem> userFavorites = mockFavoriteActionTypes
        .map((type) =>
            allFinansiaActions.firstWhere((action) => action.type == type))
        .toList();

    final bool isExpanded = _state == QuickActionState.expanded;

    List<DashboardMenuItem> renderList = [];
    if (isExpanded) {
      renderList.addAll(userFavorites.take(7));
      // ✅ Menyuntikkan System Button "Lainnya"
      renderList.add(
        const DashboardMenuItem(
          type: QuickActionType.others,
          icon: Icons.grid_view_rounded,
          label: "Lainnya",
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
              const Text("Aksi Cepat",
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.neutral900)),
              TextButton(
                onPressed: () {
                  setState(() {
                    _state = isExpanded
                        ? QuickActionState.collapsed
                        : QuickActionState.expanded;
                  });
                },
                child: Text(isExpanded ? "Sembunyikan" : "Lihat Semua",
                    style: const TextStyle(
                        fontWeight: FontWeight.w600, fontSize: 13)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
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
              childAspectRatio: 0.8,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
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
        color: Colors.transparent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 56,
              width: 56,
              decoration: BoxDecoration(
                  color: isSystemButton
                      ? AppColors.neutral200
                      : item.color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(16)),
              child: Icon(item.icon,
                  color: isSystemButton ? AppColors.neutral700 : item.color,
                  size: 28),
            ),
            const SizedBox(height: 8),
            Text(
              item.label,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                  color: AppColors.neutral700,
                  fontSize: 11,
                  fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
