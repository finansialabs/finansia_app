# 07_WORKFLOW

**Version:** 2.0.0 (Reconstructed & Linier-Focused)  
**Status:** LOCKED & ACTIVE  
**Target Readers:** Autonomous AI Development Agents (Codex, Claude Code, Gemini VS Code Workspace)  
**Single Source of Truth (SSOT):** Alur Kerja Harian & Disiplin Manajemen Git Finansia

---

## BAB 1: Strategi Pencabangan Repositori (Git Branching Strategy)

Semua pengembang (manusia maupun Agen AI) DILARANG melakukan pekerjaan langsung di cabang utama (main). Semua pekerjaan WAJIB diisolasi ke dalam cabang spesifik dengan format penamaan berikut:

1. Cabang Utama (main):
   Sumber kebenaran kode yang stabil dan siap rilis. Dilarang melakukan komit langsung ke cabang ini.
2. Cabang Fitur (feature/...):
   Digunakan untuk pengerjaan UI Slicing dan fitur baru pada Fase 3A ke atas.
   Format: feature/nama_modul_snake_case (Contoh: feature/wallet_management)
3. Cabang Refaktor (refactor/...):
   Digunakan khusus untuk optimisasi dan pembersihan hutang teknis di fase Sprint Refactor.
   Format: refactor/nama_komponen (Contoh: refactor/app_avatar_shared)
4. Cabang Perbaikan (fix/...):
   Digunakan untuk menambal bug mendesak.
   Format: fix/nama_bug (Contoh: fix/wallet_balance_overflow)

---

## BAB 2: Standar Pesan Komit (Conventional Commits Standard)

Setiap penyimpanan rekam jejak Git WAJIB menggunakan format Conventional Commits agar riwayat repositori rapi dan mudah dilacak oleh mesin rilis otomatis.

Format Wajib: 
tipe(cakupan): deskripsi singkat pekerjaan

Daftar Tipe Komit yang Diizinkan:
* feat: Menambah fungsionalitas, layar, atau UI widget baru.
* fix: Memperbaiki cacat sistem (bug) atau malfungsi layout UI.
* refactor: Menulis ulang kode tanpa mengubah perilaku fitur (misal: membersihkan warna hardcode, memecah widget yang terlalu besar).
* docs: Mengubah, menambah, atau merekonstruksi dokumen Knowledge Base.
* chore: Pekerjaan pemeliharaan murni (misal: memperbarui versi package, mengatur linter).

Contoh Valid:
* feat(wallet): menambahkan tampilan daftar kartu dompet
* refactor(dashboard): mengekstrak widget saldo ke shared component
* fix(auth): memperbaiki crash saat memuat biometric guard

---

## BAB 3: Alur Kerja Pengembangan Fitur Baru (Fase 3A UI Complete)

Alur kerja ini bersifat linier dan wajib digunakan saat tim memproduksi layar baru atau melengkapi sub-modul Kategori A dan Kategori B:

Tahap 1: Sinkronisasi Dokumen Requirement
Membaca dan memvalidasi kebutuhan layar spesifik pada file 02_REQUIREMENT_REGISTRY.

Tahap 2: Isolasi Ruang Kerja
Membuat dan berpindah ke cabang Git baru (git checkout -b feature/nama_layar).

Tahap 3: Implementasi Clean Architecture
Mengeksekusi kode secara bertahap mulai dari:
1. Menyiapkan entitas dan usecase di lapisan Domain (Jika diperlukan simulasi).
2. Mendesain Shared Component yang dapat digunakan ulang.
3. Melakukan Slicing UI di lapisan Presentation menggunakan data dummy statis yang diinjeksi murni dari Parent Widget.

Tahap 4: Eksekusi Quality Gate
Menjalankan otomasi terminal secara berurutan: `dart format .` dilanjutkan dengan `flutter analyze`.

Tahap 5: Archiving & Pengajuan Tinjauan
Melakukan kommit Git sesuai Conventional Commits, lalu mengajukan penggabungan kode (Merge Request) ke Product Owner untuk peninjauan antarmuka visual secara interaktif di emulator.

---

## BAB 4: Alur Kerja Khusus Sprint Refactor (Architecture Freeze)

Siklus ini merupakan mode ketat yang memprioritaskan pembersihan kode lama (Fase 2) dan pembentukan fondasi arsitektur sebelum integrasi basis data Supabase berjalan.

Aturan Mutlak Sprint Refactor:
* DILARANG KERAS merancang atau menyisipkan layar baru.
* DILARANG MEROMBAK estetika desain tata letak yang sudah disetujui.
* FOKUS MURNI pada 4 hal: 
  1. Ekstraksi Shared Components (contoh: AppAvatar, PrimaryButton).
  2. Implementasi Parent Data Injection (mengubah Child Widget menjadi StatelessWidget).
  3. Pembersihan variabel warna manual menjadi AppColors.
  4. Pemusatan format angka mata uang via CurrencyFormatter.rupiah().

Siklus Eksekusi Refactor:
Pilih Target -> Eksekusi Pembersihan -> Lulus Analyzer (Zero Warning) -> Komit (refactor: ...) -> Tandai Selesai di Roadmap Checklist.

---

## BAB 5: Protokol Kolaborasi Operasional Agen AI

Agar Codex dan Claude Code dapat bekerja sinkron sebagai Engineering Assistant tanpa merusak basis kode, setiap AI WAJIB mematuhi urutan berikut ketika menerima perintah dari Product Owner (Anda):

1. Verifikasi Pengetahuan: AI wajib memindai 01_DECISION_REGISTRY dan 04_ARCHITECTURE sebelum menyentuh file .dart apa pun.
2. No Ego Principle: Jika kode lama terlihat "kurang canggih", AI DILARANG menghapusnya secara sepihak untuk menerapkan pola baru, kecuali pola tersebut didukung oleh aturan di 05_ENGINEERING_STANDARD.
3. Eskalasi Keraguan (If Unsure): Jika terjadi persimpangan logika antara dua standar (contoh: antara mengutamakan keterbacaan vs. visual premium), AI wajib menghentikan eksekusi dan bertanya: "Perlu dikonfirmasi kepada PO."

---

## BAB 6: Status & Kebijakan Penguncian Dokumen (Lock Policy)

Berkas 07_WORKFLOW.md ini berstatus LOCKED. Modifikasi urutan alur kerja harian hanya diizinkan melalui persetujuan bersama dan Architecture Decision Record (ADR) yang baru.
