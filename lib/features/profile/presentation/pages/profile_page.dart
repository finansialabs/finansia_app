import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/presentation/widgets/app_avatar.dart';
import '../widgets/premium_paywall_banner.dart';
import '../widgets/profile_menu_item.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text('Profil Saya',
            style: TextStyle(
                color: AppColors.neutral900,
                fontSize: 18,
                fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // 1. Header Profil
            const Row(
              children: [
                // ✅ UPDATE: Penggunaan enum sesuai standar
                AppAvatar(radius: 32, gender: UserGender.unknown),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ✅ UPDATE: Nama universal
                      Text('Nama Pengguna',
                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: AppColors.neutral900)),
                      SizedBox(height: 4),
                      Text('pengguna@finansia.com',
                          style: TextStyle(
                              fontSize: 14, color: AppColors.textSecondary)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),

            // 2. Banner Premium (Sama)
            const PremiumPaywallBanner(),
            const SizedBox(height: 32),

            // 3. Menu Profil (Sama)
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('Data & Keamanan',
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.neutral400)),
            ),
            const SizedBox(height: 8),
            ProfileMenuItem(
                icon: Icons.file_download_outlined,
                title: 'Ekspor Data Laporan',
                subtitle: 'Unduh transaksi dalam format CSV/PDF',
                onTap: () {}),
            ProfileMenuItem(
                icon: Icons.cloud_upload_outlined,
                title: 'Backup Data ke Cloud',
                subtitle: 'Terakhir dicadangkan: Kemarin',
                onTap: () {}),
            ProfileMenuItem(
                icon: Icons.lock_outline_rounded,
                title: 'Ubah PIN Keamanan',
                onTap: () {}),

            const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Divider(color: AppColors.neutral200)),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text('Lainnya',
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.neutral400)),
            ),
            const SizedBox(height: 8),
            ProfileMenuItem(
                icon: Icons.palette_outlined,
                title: 'Tema Aplikasi',
                trailing: const Text('Terang',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: AppColors.primary)),
                onTap: () {}),
            ProfileMenuItem(
                icon: Icons.info_outline_rounded,
                title: 'Tentang Finansia',
                subtitle: 'Versi 1.0.0',
                onTap: () {}),
            const SizedBox(height: 16),
            ProfileMenuItem(
                icon: Icons.logout_rounded,
                title: 'Keluar Akun',
                isDanger: true,
                onTap: () {}),
          ],
        ),
      ),
    );
  }
}
