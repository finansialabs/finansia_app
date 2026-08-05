# 09_DESIGN_SYSTEM

**Version:** 2.2.0 (Merged Liquid Glass & Lottie Asset Requirements Content)  
**Status:** LOCKED & ACTIVE  
**Target Readers:** Autonomous AI Development Agents (Codex, Claude Code, Gemini VS Code Workspace)  
**Single Source of Truth (SSOT):** Aturan Visual, Token Desain, dan Manajemen Aset UI Finansia

---

## BAB 1: Filosofi Desain Antarmuka

### 1.1 Financial Readability First
Dalam aplikasi Finansia, keterbacaan angka dan data numerik adalah prioritas tertinggi di atas estetika grafis. 
* AI Agents DILARANG mengorbankan kontras warna teks demi mempercantik antarmuka (Anti-Dribbble Syndrome).
* Format angka nominal uang WAJIB menggunakan utilitas terpusat CurrencyFormatter.rupiah(amount) yang akan menghilangkan angka desimal di belakang koma untuk merapikan tampilan (contoh: Rp 150.000).

### 1.2 Pengecualian Liquid Glass (Glassmorphism)
Aturan minimalis memiliki satu pengecualian mutlak (berdasarkan PO Override Titah Khusus):
* Desain Liquid Glass hanya diperbolehkan untuk hero ringkasan finansial, segmented control, filter tanggal, export, notification, dan header action yang setara.
* DILARANG menerapkan Liquid Glass pada list item, form input, quick action, atau konten berulang yang ikut bergeser saat scrolling.
* Hero finansial yang menampilkan nominal sensitif wajib menyediakan opsi "Hide Balance" melalui shared component yang sama.

---

## BAB 2: Standardisasi Token Warna (AppColors)

Seluruh penggunaan warna di dalam komponen UI WAJIB dipanggil dari kelas token terpusat AppColors. 

### 2.1 Larangan Keras Hardcode Warna
AI Agents DILARANG KERAS memanggil literal warna lokal di dalam fungsi build(), seperti:
* Colors.green, Colors.red, Colors.white.
* Color(0xFF0000), Color.fromRGBO(...).
* Colors.black.withOpacity(0.5).

### 2.2 Struktur AppColors
Semua warna harus merujuk pada properti statis konstan di dalam file `lib/core/theme/app_colors.dart`.
Contoh Token Wajib (Harus dikembangkan lebih lanjut di file dart, bukan di-hardcode):
* AppColors.background (Warna latar belakang utama)
* AppColors.cardBackground (Latar belakang kartu/wadah)
* AppColors.textPrimary (Teks utama)
* AppColors.textSecondary (Teks deskripsi pendukung)
* AppColors.success (Indikator pemasukan/berhasil)
* AppColors.danger (Indikator pengeluaran/galat/error)
* AppColors.error (Alias untuk danger - gunakan salah satu secara konsisten)

---

## BAB 3: Standardisasi Tipografi (AppTypography)

Seperti halnya warna, seluruh gaya teks (TextStyle) WAJIB dipanggil dari kelas AppTypography di dalam lib/design_system/typography.dart.

* DILARANG membuat TextStyle() manual dengan mendefinisikan fontSize dan fontWeight berulang-ulang di setiap widget.
* Contoh Pemanggilan Wajib: Text(formattedBalance, style: AppTypography.amountLarge)

---

## BAB 4: Manajemen Aset Animasi (Lottie Standards)

Karena arsitektur Finansia saat ini sedang berada dalam masa Architecture Freeze (Pembekuan Dependensi), pengelolaan animasi diatur dengan sangat kaku:

### 4.1 Pengecualian Dependensi Lottie
* Hanya satu dependensi animasi yang diizinkan untuk diinstal ke dalam pubspec.yaml oleh AI Agents, yaitu: lottie: ^3.1.2.
* DILARANG menambah package animasi alternatif lainnya.

### 4.2 Larangan Pewarnaan Dinamis di Runtime
* AI Agents DILARANG mewarnai aset Lottie secara dinamis saat aplikasi berjalan (runtime) menggunakan LottieDelegates. Pengujian membuktikan metode ini memicu lonjakan CPU dan kegagalan pewarnaan vektor pada Material 3.

### 4.3 Skrip Manipulasi Fisik Vektor (Pre-Bundling)
* Modifikasi warna animasi JSON Lottie (contoh: scan.json) WAJIB diselesaikan secara fisik dengan mengubah nilai warna vektor langsung di dalam source file JSON menjadi putih murni [1, 1, 1, 1].
* Proses pengubahan nilai JSON ini harus dilakukan menggunakan skrip eksternal (misal: Python script) SEBELUM aset animasi tersebut didaftarkan ke dalam proyek Flutter.

---

## BAB 5: Komponen Visual Wajib (Mandatory Shared Components)

AI Agents WAJIB menggunakan komponen bersama (Shared Components) yang telah distandardisasi apabila membangun layar baru:

1. AppAvatar: Located at `lib/shared/presentation/widgets/app_avatar.dart`. Digunakan untuk seluruh tampilan foto profil pengguna.
2. Skeleton / Shimmer Loading: Located at `lib/shared/presentation/widgets/skeleton_shimmer.dart`. Komponen placeholder berwarna abu-abu tipis yang WAJIB dimunculkan menutupi area angka atau daftar saat aplikasi memuat data asinkron atau saat internet terputus.
3. Persistent Offline Banner: Located at `lib/shared/presentation/widgets/offline_banner.dart`. Pita peringatan melayang berwarna Merah/Hitam yang WAJIB muncul secara otomatis di bagian bawah layar saat konektivitas internet hilang.
4. AppMainPageHeader: Located at `lib/shared/presentation/widgets/app_main_page_header.dart`. Constructor default hanya digunakan ketika screen sedang dirender di dalam shell bottom navigation aktif: judul putih `20px` rata kiri, tanpa tombol kembali, dan action rata kanan. Constructor `AppMainPageHeader.detail` wajib dipakai ketika screen dibuka sebagai route standalone/Quick Action maupun screen turunan: tombol kembali di kiri, judul `20px` tepat di tengah viewport, serta action opsional di kanan. Karena itu `Transaksi`, `Laporan`, dan `Dompet` berubah ke layout detail ketika dibuka dari Quick Action. Slot kiri dan kanan wajib simetris agar action tidak menggeser judul.
5. AppBalanceHeroCard: Located at `lib/shared/presentation/widgets/app_balance_hero_card.dart`. Digunakan untuk hero saldo/ringkasan finansial dengan kontrol privasi nominal.
6. AppGlassIconButton: Located at `lib/shared/presentation/widgets/app_glass_icon_button.dart`. Digunakan untuk notification dan action lingkaran pada header.
7. AppSegmentedControl: Located at `lib/shared/presentation/widgets/app_segmented_control.dart`. Digunakan untuk pilihan mode/periode dengan sliding indicator.
8. AppDatePicker: Located at `lib/shared/presentation/widgets/app_date_picker.dart`. Digunakan untuk pemilihan tanggal tunggal maupun rentang tanggal.
9. AppNavigationMetrics: Located at `lib/shared/design_system/app_navigation_metrics.dart`. Menjadi sumber tunggal tinggi bottom navigation, ukuran serta protrusi FAB, dan padding akhir konten. Screen di dalam shell bottom navigation wajib menjaga data di atas area ini. FAB AI Scan berukuran `52px` dan hanya boleh menonjol seperempat ukurannya (`13px`) di atas bottom navigation. Konten wajib keluar dari viewport sebelum memasuki area interaktif FAB/navbar, tanpa memperbesar permukaan bottom navigation.

---

## BAB 6: Standar Liquid Glass (Liquid Glass Material Levels)

Liquid Glass di Finansia harus terasa seperti material, bukan sekadar container transparan. Prinsip wajib:
- **Background-aware:** Glass mengambil warna/tekstur dari background di belakangnya melalui blur
- **Depth hierarchy:** Semakin penting elemen, semakin kuat edge, shadow, dan tint-nya
- **Readability first:** Teks nominal, label, dan CTA tidak boleh kalah oleh transparansi
- **Selective usage:** Glass hanya dipakai pada komponen yang diizinkan

### 6.1 Level Material

| Level | Penggunaan | Karakter |
|-------|-----------|----------|
| **Subtle** | Filter date field, filter option, date picker control | Opacity tinggi, blur sedang, shadow lembut, border tipis |
| **Medium** | Segmented control 3-in-1, export button, filter panel/action | Blur lebih kuat, highlight edge terlihat, border putih halus |
| **Prominent** | Hero saldo/ringkasan finansial Dashboard, Wallet, dan Analytics | Tint lebih kaya, edge highlight paling jelas, shadow dalam |
| **Chrome** | Notification button, header action setara notification | Compact, border/highlight tajam, blur tinggi |

### 6.2 Larangan Liquid Glass
DILARANG menggunakan Liquid Glass untuk:
- List item kecil
- Quick action icon
- Transaksi terakhir / recent transactions
- Wallet card
- Saving target card
- KPR result card
- Premium banner

### 6.3 Checklist Visual QA Liquid Glass
Sebelum merge komponen Liquid Glass, QA wajib memastikan:
1. ✅ Hierarchy jelas antara konten utama dan control
2. ✅ Nominal uang terbaca dalam sekali lihat
3. ✅ Edge highlight terlihat tanpa terasa seperti border biasa
4. ✅ Surface terasa floating, bukan ditempel
5. ✅ Screen dengan fungsi sama memakai komponen shared yang sama
6. ✅ Glass tidak mengganggu scroll dan scanability

---

## BAB 7: Persyaratan Aset Lottie (Lottie Asset Requirements)

### 7.1 Aturan Penggunaan
- Loading data screen, list, card, chart, wallet, transaksi, dan laporan **WAJIB** menggunakan skeleton
- Lottie **TIDAK** digunakan untuk menu, tab, toolbar, quick action icon, atau icon navigasi
- Lottie **BOLEH** digunakan untuk success, error, empty state, scanner processing, voice wave, dan premium feedback

### 7.2 Struktur Folder Asset
```
assets/lotties/
```

### 7.3 Asset Minimum Wajib (Fase 3A)

| File Lottie | Prioritas | Dipakai Untuk | Module |
|:------------|:---------:|:-------------|:-------|
| `success.json` | Wajib | Feedback aksi berhasil umum | Shared |
| `error.json` | Wajib | Error umum, validasi gagal, request gagal | Shared |
| `empty_state.json` | Wajib | Empty state generik | Shared |
| `scanner_processing.json` | Wajib | OCR sedang memproses struk | Scanner |
| `scanner_success.json` | Wajib | Struk berhasil dibaca | Scanner |
| `scanner_failed.json` | Wajib | Struk blur/tidak terbaca | Scanner |
| `wallet_empty.json` | Wajib | Belum ada dompet | Wallet |
| `transaction_empty.json` | Wajib | Belum ada transaksi/history kosong | Transaction |
| `target_empty.json` | Wajib | Belum ada target tabungan | Planning |
| `target_completed.json` | Wajib | Target tabungan tercapai | Planning |
| `bill_empty.json` | Wajib | Belum ada tagihan/langganan | Bills |
| `bill_paid.json` | Wajib | Tagihan berhasil dilunasi | Bills |
| `debt_empty.json` | Wajib | Belum ada utang/piutang | Debt |
| `debt_paid.json` | Wajib | Utang/piutang selesai/lunas | Debt |
| `report_empty.json` | Wajib | Belum ada data laporan | Analytics |

### 7.4 Asset Opsional per Module

| File Lottie | Prioritas | Dipakai Untuk | Module |
|:------------|:---------:|:-------------|:-------|
| `warning.json` | Opsional | Peringatan non-fatal, jatuh tempo | Shared |
| `voice_wave.json` | Wajib Fase 3E | Voice input sedang mendengarkan | AI/Voice |
| `voice_processing.json` | Wajib Fase 3E | Voice sedang diproses | AI/Voice |
| `pin_success.json` | Opsional | PIN berhasil dibuat/diubah | Auth |
| `pin_error.json` | Opsional | PIN salah atau tidak cocok | Auth |
| `session_expired.json` | Opsional Fase 3D | Sesi habis | Auth |
| `wallet_added.json` | Opsional | Dompet berhasil dibuat | Wallet |
| `wallet_transfer_success.json` | Opsional | Transfer berhasil | Wallet |
| `income_success.json` | Opsional | Pemasukan tersimpan | Transaction |
| `expense_success.json` | Opsional | Pengeluaran tersimpan | Transaction |
| `transfer_success.json` | Opsional | Transfer tersimpan | Transaction |
| `target_created.json` | Opsional | Target berhasil dibuat | Planning |
| `saving_progress.json` | Opsional | Momen kontribusi target | Planning |
| `bill_due.json` | Opsional | Tagihan mendekati jatuh tempo | Bills |
| `subscription_added.json` | Opsional | Langganan berhasil dibuat | Bills |
| `debt_added.json` | Opsional | Utang berhasil dicatat | Debt |
| `debt_reminder.json` | Opsional | Pengingat jatuh tempo | Debt |
| `export_success.json` | Wajib Fase 3E | PDF/CSV berhasil dibuat | Analytics |
| `export_error.json` | Wajib Fase 3E | PDF/CSV gagal dibuat | Analytics |
| `premium_unlock.json` | Opsional | Upgrade PRO berhasil | Profile |

---

## BAB 8: Lock Policy
Berkas 09_DESIGN_SYSTEM.md ini bersifat LOCKED. Perubahan pada token desain, library animasi, atau font hanya dapat dilakukan melalui persetujuan tertulis dari Product Owner dan direkam dalam Architecture Decision Record.
