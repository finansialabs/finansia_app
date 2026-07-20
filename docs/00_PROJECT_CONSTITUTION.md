# 00_PROJECT_CONSTITUTION & CORE AI ENGINEERING SPECIFICATION

**Version:** 2.2.0 (Merged AI Hybrid Strategy Content)  
**Status:** LOCKED & ACTIVE  
**Target Readers:** Autonomous AI Development Agents (Codex, Claude Code, Gemini VS Code Workspace)  
**Core Directive:** One Document, One Responsibility (Single Source of Truth)

---

## BAB 1: Filosofi Produk & Hukum Otoritas Mutlak

### 1.1 Financial Intelligence Principle
Finansia tidak dibangun di atas kecerdasan buatan (AI) yang bersifat generatif atau probabilistik. Finansia secara fundamental dibangun di atas **Financial Intelligence deterministik** (aturan bisnis keuangan yang pasti). AI hanyalah sebuah alat bantu (*tooling*) khusus yang baru boleh diaktifkan ketika mesin komputasi keuangan deterministik mencapai batas kemampuannya. 
Arsitektur kode harus terisolasi dari ketergantungan model bahasa tertentu. Komponen bisnis utama wajib tetap berfungsi secara utuh walaupun penyedia atau model LLM pihak ketiga diganti seluruhnya di masa mendatang.

### 1.2 No Ego Principle & Product Owner Override
Titah dan instruksi langsung dari Product Owner (PO) merupakan manifestasi hukum arsitektural tertinggi di dalam proyek ini. Keputusan PO membatalkan segala aturan standar operasional, arsitektur dasar, atau rekomendasi optimisasi teknis yang pernah dikeluarkan oleh AI Code Reviewer atau Lead Auditor sebelumnya. 
AI Agents **DILARANG HARDCODE** untuk menolak perintah perubahan dari PO dengan dalih "melanggar standar lama". Setiap pengecualian yang disetujui langsung oleh PO wajib dianggap sebagai hukum aktif yang mengikat komponen terkait.

---

## BAB 2: Layered Intelligence Architecture

Untuk meminimalkan latensi dan menghemat biaya token komputasi awan secara ekstrem, Finansia menerapkan arsitektur kecerdasan bertingkat (**Layered Intelligence**). Seluruh AI Agents di VS Code wajib mengimplementasikan pengolahan data sensitif dan interaksi AI dengan mengikuti alur linier yang kaku berikut:

[Data Input/Perintah] 
         │
         ▼
[Rule Engine Lokal (Deterministik)]
         │
         ▼
[Modular Structural Parser]
         │
         ▼
[Core Financial Engine Specification]
         │
         ▼
[Narrative Engine & Local Template Drift DB]
         │
         ▼
[Cloud LLM Fallback Gateway (OpenAI / Gemini Cloud)]

Setiap lapisan wajib menyelesaikan tugasnya secara maksimal sebelum melempar beban kerja ke lapisan di bawahnya. Pemanggilan lapisan Cloud LLM tanpa melewati penyaringan Rule Engine lokal dianggap sebagai sebuah kegagalan pemrosesan arsitektural (*Architectural Fault*).

---

## BAB 3: Fitur AI Spesifik & Batasan Implementasi

### 3.1 Narrative Engine & AI CMS (Penyelamat Kuota Token)
AI Agents **DILARANG KERAS** memanggil API Cloud LLM langsung untuk membuat kalimat atau teks analisis keuangan harian pengguna. Evaluasi aritmatika dan tren wajib diselesaikan sepenuhnya di perangkat lokal melalui *Rule Engine*. Hasil evaluasi lokal berupa kode status kemudian dicocokkan dengan skema berikut:
* **Database Sinkronisasi:** Kalimat analisis, saran taktis, dan pola teks narasi disimpan terpusat di backend Supabase (sebagai AI CMS) dan disinkronkan secara real-time ke dalam database lokal perangkat menggunakan package **Drift**.
* **Mekanisme Rendering:** Kalimat analisis dirender secara lokal dengan menyuntikkan angka riil ke dalam template dari database lokal Drift.
* **Cloud LLM Gate:** Akses jaringan ke Cloud LLM eksternal hanya diperbolehkan eksklusif untuk fitur *AI Chat Companion* interaktif dan pengecekan draf transaksi manual yang memiliki ambiguitas tingkat tinggi yang tidak bisa dipecahkan oleh Rule Engine lokal.

### 3.2 Regulasi AI Scanner (OCR)
Komponen pemindai dokumen atau struk belanja **WAJIB** menerapkan logika *Itemized Parsing*. Struk tidak boleh dibaca sebagai satu kesatuan transaksi monolitik. AI harus memecah struk belanja menjadi baris-baris item independen berstruktur objek modular (Nama Item, Harga Satuan, Kuantitas), lalu melakukan pemetaan dan kategorisasi otomatis ke multi-kategori transaksi secara instan tanpa membebani memori utama.

### 3.3 Regulasi AI Voice Input
Fitur masukan suara **WAJIB** memproses rekaman audio lokal melalui modul *Speech-to-Text* terenkripsi di dalam *sandbox* aplikasi. Hasil konversi teks wajib diurai menggunakan *Rule-Based Engine tokenless* di sisi klien untuk mendeteksi variabel jumlah uang, nama dompet, dan kategori, sebelum payload tersebut disuntikkan ke dalam form transaksi cerdas 3-in-1.

### 3.4 Alur Voice Input Detail (Step-by-Step)
Implementasi voice input mengikuti urutan berikut:
1. User menekan tombol input suara pada form transaksi.
2. Android speech recognizer menangkap rekaman suara dan menghasilkan teks.
3. Rule-based parser lokal mencoba membaca teks menjadi draft transaksi.
4. Jika teks ambigu atau tidak bisa diparse, teks dikirim ke AI text parser.
5. AI mengembalikan draft transaksi terstruktur (jumlah, kategori, dompet).
6. User melihat review form dengan data hasil voice.
7. User **wajib konfirmasi** sebelum transaksi disimpan ke database.

### 3.5 Alur Scan OCR Detail (Step-by-Step)
Implementasi scan AI mengikuti urutan berikut:
1. User mengarahkan kamera ke struk belanja.
2. Image preprocessing dilakukan di device (crop, contrast adjustment).
3. OCR lokal/device membaca teks dari gambar.
4. Rule-based parser lokal membaca hasil OCR.
5. AI text parser dipakai bila confidence rendah atau struktur struk kompleks.
6. Hasil masuk review form.
7. User **wajib konfirmasi** sebelum transaksi disimpan ke database.

### 3.6 Konfirmasi Mandatory (User Confirmation)
Semua output AI yang mengubah data keuangan **WAJIB** melewati review user. Konfirmasi wajib diperlukan untuk:
1. Transaksi dari scan struk belanja.
2. Transaksi dari voice input.
3. Perubahan kategori/dompet yang dilakukan oleh AI.
4. Rekomendasi budget yang akan diterapkan.
5. Pengingat/tagihan yang dibuat secara otomatis oleh AI.

### 3.7 Dampak Biaya & Efisiensi AI
Strategi AI Hybrid ini dirancang untuk **mengurangi biaya operasional** dengan prinsip:
- Voice tidak mengirim audio ke cloud secara default (gunakan speech recognition bawaan Android).
- Scan tidak mengirim gambar mentah ke AI secara default (gunakan OCR lokal).
- AI menerima teks ringkas hasil ekstraksi, bukan media besar.
- Rule parser lokal menangani kasus sederhana tanpa melibatkan Cloud LLM.
- Kuota token hanya digunakan ketika Rule Engine lokal tidak mampu menangani ambiguitas.

---

## BAB 4: Matriks Alokasi Kredit & Batasan Bersyarat AI

AI Agents wajib mengamankan gerbang akses API fitur AI dengan menerapkan skema pembatasan kuota kredit mingguan (*AI Weekly Credits Framework*) serta limitasi durasi masukan suara pada lapisan presentasi data sesuai dengan tabel berikut:

| Tier Langganan | Kuota Kredit AI / Minggu | Limit Durasi Voice Input | Fitur Keamanan & Kapabilitas Terbuka |
| :--- | :--- | :--- | :--- |
| **Free (Gratis)** | 20 Kredit / Minggu | Maksimal 30 Detik | Basic Multi-Category Scanner, Standard Ad-Supported UI Layout |
| **Lite** | 60 Kredit / Minggu | Maksimal 30 Detik | Narrative Financial Engine, Drift Local Template Synchronization |
| **Pro Premium** | Unlimited (200 Kredit FUP Failsafe) | Maksimal 60 Detik | Full AI Cashflow Forecast, Voice Form Automation, Financial Coach Chat Companion |

---

## BAB 5: Konstitusi UI/UX & Global Architecture Constraints

Setiap perancangan komponen layar (*screen*) baru di luar modul Dashboard yang sedang dikerjakan wajib mematuhi batasan mutlak (*Global Architecture Constraints*) ini untuk mencegah terjadinya efek malfungsi visual (*Anti-Dribbble Syndrome*):

1. **Financial Readability First:** Keterbacaan angka transaksi keuangan adalah prioritas absolut di atas estetika grafis. 
2. **Pengecualian Desain Liquid Glass:** Berdasarkan *PO Override Titah Khusus*, visual **Liquid Glass (Glassmorphism)** resmi diizinkan khusus untuk kartu aset utama (seperti `header_balance_card.dart`). Desain wajib menggunakan material transparan berlapis shadow tipis tanpa merusak rendering frame-rate `CustomScrollView` secara global. Kotak rincian pemasukan/pengeluaran pada kartu ini dihapus secara permanen untuk menjaga minimalisme antarmuka. Opsi *Hide Balance* wajib tersedia.
3. **Wallet Asset Parity:** Seluruh Wallet Module wajib memperlakukan kategori *Cash* (Uang Tunai) setara kedudukannya dengan Rekening Bank, E-Wallet, dan Kartu Kredit di dalam skema objek, penyortiran, pencarian, filter, dan presentasi antarmuka data.
4. **Single Action FAB Rule:** Dilarang membuat dua jalur navigasi atau tombol duplikat untuk memicu fungsi penambahan dompet/rekening. Gerbang tunggal aksi penambahan murni dikonsolidasikan melalui satu komponen *Expandable Floating Action Button* (FAB) yang melayang presisi di atas bar navigasi bawah.
5. **Strictly Online & Realtime Ecosystem:** Finansia tidak memelihara local offline database untuk antrean transaksi kompleks ataupun menyediakan fitur ekspor-impor backup manual karena data disinkronkan langsung ke cloud Supabase secara real-time.
6. **Offline UX Standard:** Apabila koneksi internet terputus, aplikasi **DILARANG CRASH** atau menampilkan halaman galat bawaan. Lapisan presentasi wajib menampilkan komponen *Skeleton Shimmer Loading* pada area data numerik dan memunculkan *Persistent Offline Banner* (berwarna Merah/Hitam) yang melayang statis di sisi bawah layar untuk menjaga pengalaman pengguna.

---

## BAB 6: Cetak Biru Kode Agent-Ready (Parent Data Injection)

Untuk mencegah disonansi kognitif AI dan menghindari desinkronisasi status manajemen state pada widget anak (*child widget*), seluruh AI Agents dilarang keras menginisialisasi warna acak, fungsi penampung kosong (*code placeholder*), ataupun mengalokasikan objek mock dummy di dalam fungsi `build()` komponen anak. Data wajib disuntikkan secara linier dari komponen induk cerdas (*Smart Parent Components*).

AI Agents wajib mereproduksi pola pemrograman sesuai dengan cetak biru resmi berikut:

import 'package:flutter/material.dart';

/// [ENTITAS DOMAIN MUTLAK]
class WalletEntity {
  final String id;
  final String name;
  final double balance;

  const WalletEntity({
    required this.id,
    required this.name,
    required this.balance,
  });
}

/// [FORMATTER GLOBAL TERPUSAT]
class CurrencyFormatter {
  static String rupiah(double amount) {
    // Implementasi pemformatan terpusat tanpa desimal sesuai standar FDL
    return 'Rp ${amount.toStringAsFixed(0).replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]}.',
        )}';
  }
}

/// [TOKEN WARNA DESIGN SYSTEM TERPUSAT]
class AppColors {
  static const Color cardBackground = Color(0xFF1A202C);
  static const Color textPrimary = Color(0xFFFFFFFF);
}

class AppTypography {
  static const TextStyle amountMedium = TextStyle(
    fontSize: 18.0,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );
}

/// [CETAK BIRU: STATALESS DUMB CHILD WIDGET]
/// Mematuhi Parent Data Injection Framework. Tidak mengelola state mandiri.
class AppWalletCard extends StatelessWidget {
  final WalletEntity wallet;
  final VoidCallback onTap;

  const AppWalletCard({
    super.key,
    required this.wallet,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Pemanggilan formatter mata uang wajib mengacu pada token global terpusat
    final formattedBalance = CurrencyFormatter.rupiah(wallet.balance);
    
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Text(
          formattedBalance, 
          style: AppTypography.amountMedium,
        ),
      ),
    );
  }
}

---

## BAB 7: Protokol Kepatuhan Eksekusi Kode VS Code Agents

Sebelum melakukan penggabungan cabang kode (*code merge*) ke branch utama atau menyerahkan hasil pekerjaan visual slicing ke hadapan Product Owner, Claude Code, Codex, dan Gemini VS Code Extension **WAJIB** memenuhi kriteria gerbang keluar (*Exit Gate Criteria*) secara mandiri:

1. **Terminal Quality Automation:** Menjalankan urutan perintah otomasi terminal secara linier: `dart format .` dilanjutkan dengan pengujian statis `flutter analyze`. Hasil akhir analisis kompilator wajib berstatus **Zero Issues / Zero Warnings**.
2. **Dependensi & Pembekuan Package:** Seluruh dependensi pihak ketiga dibekukan (*Architecture Freeze*). Satu-satunya pengecualian penambahan dependensi baru yang disetujui PO hanya berlaku untuk package **Lottie (^3.1.2)**.
3. **Modifikasi Vektor Animasi Lottie:** Berkas animasi JSON Lottie (contoh: `scan.json`) dilarang diwarnai secara dinamis melalui parameter runtime Flutter. Perubahan warna wajib diselesaikan dengan memodifikasi langsung nilai kode warna vektor di dalam source file JSON menjadi warna putih murni `[1, 1, 1, 1]` menggunakan skrip otomasi eksternal sebelum file didaftarkan ke berkas `pubspec.yaml`.
4. **Strict Environment Separation:** Pemisahan lingkungan runtime wajib dikelola secara ketat melalui isolasi variabel lingkungan. Pengujian wajib menggunakan konfigurasi `.env.development`, dan dilarang keras membocorkan atau mencampur data transaksi testing developer ke dalam ruang produksi `.env.production`.
