import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/theme/app_colors.dart';
import '../widgets/smart_ai_bottom_sheet.dart';
import 'dashboard_page.dart';
import '../../../transaction/presentation/pages/transaction_page.dart'; // ✅ Import Halaman Transaksi

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const DashboardPage(),
    const TransactionPage(), // ✅ Menggunakan Halaman Transaksi 3-in-1
    const Scaffold(
        body: Center(
            child: Text("Halaman Laporan",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)))),
    const Scaffold(
        body: Center(
            child: Text("Halaman Profil",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)))),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _openSmartAISheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      builder: (context) => const SmartAIBottomSheet(),
    );
  }

  Widget _buildNavItem(
      {required IconData icon, required String label, required int index}) {
    final isSelected = _selectedIndex == index;
    return InkWell(
      onTap: () => _onItemTapped(index),
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      child: SizedBox(
        width: 70,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected ? AppColors.primary : AppColors.neutral400,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                fontSize: 12,
                color: isSelected ? AppColors.primary : AppColors.neutral400,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor:
            Colors.transparent, // Background Status Bar tembus pandang
        // Logika cerdas: Ikon Putih jika di Dashboard, Ikon Hitam jika di tab lain
        statusBarIconBrightness:
            _selectedIndex == 0 ? Brightness.light : Brightness.dark,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: IndexedStack(
          index: _selectedIndex,
          children: _pages,
        ),

        // AREA NAVIGASI BAWAH DAN FAB
        bottomNavigationBar: SafeArea(
          child: SizedBox(
            height: 72,
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.bottomCenter,
              children: [
                // 1. Kotak Background Navigasi Bawah
                Container(
                  width: double.infinity,
                  height: 72,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(32)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 20,
                        offset: const Offset(0, -5),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(32)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildNavItem(
                            icon: Icons.home_rounded,
                            label: "Beranda",
                            index: 0),
                        _buildNavItem(
                            icon: Icons.history_rounded,
                            label: "Transaksi",
                            index: 1),
                        const SizedBox(
                            width:
                                70), // Ruang statis di tengah untuk menampung FAB
                        _buildNavItem(
                            icon: Icons.analytics_rounded,
                            label: "Laporan",
                            index: 2),
                        _buildNavItem(
                            icon: Icons.person_rounded,
                            label: "Profil",
                            index: 3),
                      ],
                    ),
                  ),
                ),

                // 2. FAB & Teks AI Scan
                Positioned(
                  bottom:
                      12, // Membuat teks "AI Scan" sejajar dengan teks menu lain
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      InkWell(
                        onTap: _openSmartAISheet,
                        borderRadius: BorderRadius.circular(24),
                        child: Container(
                          width: 48, // Ukuran proporsional
                          height: 48,
                          decoration: const BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 8,
                                offset: Offset(0, 4),
                              )
                            ],
                          ),
                          child: const Icon(
                            Icons.auto_awesome_rounded,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                      ),
                      // Jarak 8px ini mendorong FAB naik overlap 1/3 bagian
                      const SizedBox(height: 8),
                      const Text(
                        'AI Scan',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
