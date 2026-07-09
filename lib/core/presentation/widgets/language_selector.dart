import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// Import AppColors (Sesuaikan dengan path Anda jika ada garis merah)
import '../../theme/app_colors.dart';

class LanguageSelector extends StatefulWidget {
  const LanguageSelector({super.key});

  @override
  State<LanguageSelector> createState() => _LanguageSelectorState();
}

class _LanguageSelectorState extends State<LanguageSelector> {
  String _currentLang = 'id';

  // Key ini digunakan untuk mendeteksi posisi pasti tombol di layar
  final GlobalKey _buttonKey = GlobalKey();

  void _showMenu() async {
    final RenderBox button =
        _buttonKey.currentContext!.findRenderObject() as RenderBox;
    final RenderBox overlay =
        Navigator.of(context).overlay!.context.findRenderObject() as RenderBox;

    // ✅ PERUBAHAN DI SINI:
    // Mengubah posisi Offset menjadi persis di koordinat tombol agar menu menutupi ikon
    final RelativeRect position = RelativeRect.fromRect(
      Rect.fromPoints(
        button.localToGlobal(Offset.zero, ancestor: overlay),
        button.localToGlobal(button.size.bottomRight(Offset.zero),
            ancestor: overlay),
      ),
      Offset.zero & overlay.size,
    );

    final String? selected = await showMenu<String>(
      context: context,
      position: position,
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      items: <PopupMenuEntry<String>>[
        PopupMenuItem<String>(
          value: 'id',
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              SvgPicture.asset(
                'assets/icons/flags/ic_flag_id.svg',
                width: 24,
                height: 24,
              ),
              const SizedBox(width: 12),
              Text(
                'Indonesia',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight:
                      _currentLang == 'id' ? FontWeight.bold : FontWeight.w500,
                  color: _currentLang == 'id'
                      ? AppColors.primary
                      : AppColors.neutral900,
                ),
              ),
            ],
          ),
        ),
        PopupMenuItem<String>(
          value: 'en',
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              SvgPicture.asset(
                'assets/icons/flags/ic_flag_en.svg',
                width: 24,
                height: 24,
              ),
              const SizedBox(width: 12),
              Text(
                'English',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight:
                      _currentLang == 'en' ? FontWeight.bold : FontWeight.w500,
                  color: _currentLang == 'en'
                      ? AppColors.primary
                      : AppColors.neutral900,
                ),
              ),
            ],
          ),
        ),
      ],
    );

    if (selected != null) {
      setState(() {
        _currentLang = selected;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextButton(
      key: _buttonKey,
      onPressed: _showMenu,
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            _currentLang == 'id'
                ? 'assets/icons/flags/ic_flag_id.svg'
                : 'assets/icons/flags/ic_flag_en.svg',
            width: 24,
            height: 24,
          ),
          const SizedBox(width: 10),
          Text(
            _currentLang == 'id' ? 'ID' : 'EN',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.neutral900,
            ),
          ),
        ],
      ),
    );
  }
}
