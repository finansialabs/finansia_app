import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // ✅ WAJIB DITAMBAHKAN: Untuk mengontrol System UI
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'app/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Memuat Environment Dev sebagai default di Fase 1 & 2
  await dotenv.load(fileName: ".env.development");

  // ✅ MENGATUR STATUS BAR SECARA GLOBAL DI ROOT APLIKASI
  runApp(
    const AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent, // Status bar transparan penuh
        statusBarIconBrightness:
            Brightness.dark, // Ikon hitam (default untuk screen terang/putih)
        statusBarBrightness: Brightness.light, // Penyesuaian untuk iOS
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: App(),
    ),
  );
}
