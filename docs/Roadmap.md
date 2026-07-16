# ROADMAP - Proyek Finansia & Status

Dokumen ini mencerminkan peta jalan eksekusi taktis aplikasi Finansia. Status setiap fase diaudit berdasarkan aturan `MASTER_DOCUMENT_v2.0.0`, `WORKFLOW.md`, `SOP.md`, dan `ENGINEERING_STANDARD.md`.

---

## Fase 1: Inisialisasi & Fondasi [LOCKED]

Fase dasar penyiapan arsitektur global proyek.

- [x] 1. Membuat project Flutter baru (`flutter create finansia_app`).
- [x] 2. Membangun struktur folder Clean Architecture dasar berbasis Feature First.
- [x] 3. Mengatur environment variables (`.env.development`, `.env.production`) dan dependensi utama (`pubspec.yaml`).
- [x] 4. Menerapkan design system global, pengaturan tema warna awal, dan standar lokalisasi ARB.

---

## Fase 2: Core UI Slicing [LOCKED]

Pembuatan antarmuka visual murni untuk halaman-halaman utama MVP.

- [x] 1. Modul 1: Splash Screen & Onboarding Page.
- [x] 2. Modul 2: Authentication & Security UI (Login, Register, Setup PIN, Biometric Guard).
- [x] 3. Modul 3: Dashboard & Main Layout (Bottom Navigation Bar, Quick Action, Promo Banner Carousel). **Status: UI LOCKED**.
- [x] 4. Modul 4 & 5: UI Manajemen Dompet (Wallet List Card) & Form Transaksi Cerdas 3-in-1 (Pemasukan, Pengeluaran, Transfer).
- [x] 5. Modul 7: UI Simulasi KPR 240 Bulan (Kalkulator Amortisasi Flat/Fixed).
- [x] 6. Modul 6: UI Smart Bottom Sheet untuk pemicu AI Scanner.
- [x] 7. Modul 8 & 9: UI Halaman Perencanaan (Target Tabungan Card) & UI Halaman Profil Saya.

---

## Sprint Refactor: Pembekuan Arsitektur [CODE COMPLETE - PRODUCT DIRECTION V2 PENDING]

Siklus pembersihan dan penyamaan pola pemrograman global sebelum melangkah ke pembuatan layar baru.

- [x] 1. Shared Component Sweep: mengganti seluruh `CircleAvatar` untuk user/profile menjadi `AppAvatar`.
- [x] 2. Formatter Centralization: memusatkan format Rupiah ke `CurrencyFormatter.rupiah()`.
- [x] 3. Theme Consistency Guard: mengganti warna hardcode menjadi token `AppColors`.
- [x] 4. Mock Data Isolation: mengeluarkan list/object dummy dari fungsi `build()` dan memindahkannya ke `presentation/mock/` bila sesuai.
- [x] 5. UI Cleanup (Online-Only Alignment): menghapus menu turunan "Backup Data ke Cloud" karena aplikasi mengadopsi arsitektur Online-Only.
- [x] 6. TODO Standardization: menyeragamkan komentar tugas menjadi `// TODO(Fase 3): [Deskripsi Tugas]`.

Catatan gate: code refactor sudah lulus `flutter analyze`; Visual QA manual sudah dilakukan, tetapi revisi visual lama ditunda karena Product Direction v2 mengubah struktur navigasi dan prioritas module. Detail dicatat di `docs/VISUAL_QA_REPORT.md` dan `docs/PRODUCT_DIRECTION_V2.md`.

---

## Fase 3A: UI Complete [PENDING]

Tujuan fase ini adalah melengkapi seluruh screen turunan agar alur aplikasi dapat diklik dari ujung ke ujung menggunakan dummy navigation dan mock data.

Catatan Product Direction v2: Fase 3A mengikuti `docs/PRODUCT_DIRECTION_V2.md`, termasuk bottom navigation baru, profile dari avatar Dashboard, Transaksi overview 3-in-1, Laporan sebagai tab utama, Dompet berbasis kategori, Quick Action configurable, AI Chat global, dan Premium tiers.

### Standar Visual Fase 3A

- Dashboard terbaru berstatus **UI LOCKED** dan menjadi referensi visual utama: header hijau Finansia, white rounded sheet, card ringkas, Material 3 rounded icons, bottom navigation dengan FAB AI Scan, dan hierarchy yang padat namun bersih.
- Dashboard Screen tidak boleh diubah lagi tanpa instruksi eksplisit; perubahan berikutnya hanya boleh berupa bugfix kecil, wiring data, atau integrasi state/backend pada fase resmi.
- Semua screen baru harus menggunakan warna dari `AppColors`.
- Semua nilai uang harus memakai `CurrencyFormatter.rupiah()`.
- Semua avatar user harus memakai `AppAvatar`.
- Mock data harus berada di `presentation/mock/` atau dideklarasikan di luar `build()`.
- Screen baru harus berada di folder feature masing-masing, bukan folder global.
- UI Fase 3A tidak boleh menambahkan repository, datasource, Supabase call, atau business logic backend.
- Loading state seluruh screen menggunakan skeleton. Lottie hanya dipakai untuk success, error, empty state, AI processing, dan micro-feedback sesuai `docs/LOTTIE_ASSET_REQUIREMENTS.md`.
- Strategi AI hybrid mengikuti `docs/AI_HYBRID_STRATEGY.md`: proses lokal/default device lebih dulu, AI menerima teks/hasil ekstraksi, dan semua output AI yang mengubah data wajib dikonfirmasi user.

### 1. Kategori A: UI Stabil

#### Dompet (`lib/features/wallet/`)

- [ ] `presentation/pages/wallet_detail_page.dart` - Detail Dompet.
- [ ] `presentation/pages/add_wallet_page.dart` - Form Tambah Dompet Baru.
- [ ] `presentation/pages/edit_wallet_page.dart` - Form Edit Saldo/Data Dompet.
- [ ] Route dummy: `/wallet/detail`, `/wallet/add`, `/wallet/edit`.
- Catatan UI: gunakan header hijau + white sheet, wallet summary card, histori transaksi ringkas dummy, dan CTA edit.

#### Perencanaan (`lib/features/planning/`)

- [ ] `presentation/pages/saving_target_detail_page.dart` - Detail Target Tabungan.
- [ ] `presentation/pages/add_saving_target_page.dart` - Form Tambah Target Tabungan.
- [ ] `presentation/pages/completed_targets_page.dart` - Riwayat Target Lunas.
- [ ] Route dummy: `/planning/detail`, `/planning/add`, `/planning/completed`.
- Catatan UI: tampilkan progress, nominal target, nominal terkumpul, deadline, dan aktivitas kontribusi dummy.

#### Profil (`lib/features/profile/`)

- [ ] `presentation/pages/edit_profile_page.dart` - Edit Profil Pengguna.
- [ ] `presentation/pages/change_pin_page.dart` - Ubah PIN Keamanan.
- [ ] `presentation/pages/theme_settings_page.dart` - Pengaturan Tema.
- [ ] `presentation/pages/about_page.dart` - Tentang Finansia.
- [ ] Route dummy: `/profile/edit`, `/profile/change-pin`, `/profile/theme`, `/profile/about`.
- Catatan UI: edit profil wajib memakai `AppAvatar`; pengaturan tema cukup UI dummy pada Fase 3A.

#### Utang-Piutang (`lib/features/debt/`)

- [ ] `presentation/pages/debt_list_page.dart` - List Utang-Piutang Aktif.
- [ ] `presentation/pages/add_debt_page.dart` - Form Pencatatan Utang/Piutang Baru.
- [ ] `presentation/pages/debt_detail_page.dart` - Detail Utang/Piutang. Rekomendasi tambahan untuk alur klik lengkap.
- [ ] Route dummy: `/debt`, `/debt/add`, `/debt/detail`.
- Catatan UI: detail disarankan berisi pihak terkait, nominal, jatuh tempo, status, catatan, dan riwayat pembayaran dummy.

#### Tagihan & Langganan (`lib/features/bills/`)

- [ ] Lengkapi struktur feature: `data/`, `domain/`, dan `presentation/`.
- [ ] `presentation/pages/bills_list_page.dart` - List Tagihan Aktif.
- [ ] `presentation/pages/bill_calendar_page.dart` - Kalender Jatuh Tempo.
- [ ] `presentation/pages/add_subscription_page.dart` - Form Tambah Pengeluaran Berulang.
- [ ] `presentation/pages/bill_detail_page.dart` - Detail Tagihan/Langganan. Rekomendasi tambahan untuk alur klik lengkap.
- [ ] Route dummy: `/bills`, `/bills/calendar`, `/bills/add`, `/bills/detail`.
- Catatan UI: gunakan list compact, badge status, tanggal jatuh tempo, nominal, siklus berulang, dan reminder dummy.

### 2. Kategori B: UI Semi-Dinamis

#### Analytics / Laporan (`lib/features/analytics/`)

- [ ] Buat feature baru `analytics/` dengan struktur `data/`, `domain/`, dan `presentation/`.
- [ ] `presentation/pages/analytics_page.dart` - Laporan Keuangan Menyeluruh.
- [ ] Widget ringkasan: summary cards, pie chart dummy, bar chart bulanan dummy.
- [ ] Route dummy: `/analytics`.
- Catatan UI: modul ini sebaiknya berdiri sendiri, bukan ditempatkan di dashboard, karena menjadi tab/menu utama laporan.

#### Transaksi (`lib/features/transaction/`)

- [ ] `presentation/pages/transaction_history_page.dart` - Riwayat Transaksi Lengkap.
- [ ] `presentation/pages/transaction_detail_page.dart` - Detail Transaksi.
- [ ] Route dummy: `/transactions/history`, `/transactions/detail`.
- Catatan UI: history wajib memiliki search/filter layout dummy; detail wajib menampilkan kategori, dompet, tanggal, nominal, tipe transaksi, dan catatan.

#### KPR (`lib/features/kpr/`)

- [ ] `presentation/pages/kpr_history_page.dart` - Riwayat Simulasi KPR.
- [ ] `presentation/pages/kpr_result_detail_page.dart` - Detail Hasil Kalkulasi Amortisasi.
- [ ] Route dummy: `/kpr/history`, `/kpr/result-detail`.
- Catatan UI: detail hasil perlu ringkasan cicilan, total bunga, total pembayaran, dan daftar/tabel amortisasi dummy 240 bulan.

### 3. Fitur Ditunda (Kategori C)

- [ ] AI Voice Input UI (Waveform, Recognition State) - Ditunda ke Fase 3E. Speech-to-text menggunakan default bawaan Android; AI hanya menerima teks hasil transkripsi.
- [ ] Ekspor Laporan PDF/CSV - Ditunda ke Fase 3E.
- [ ] Push Notifications - Ditunda ke Fase 3E.
- Catatan: placeholder navigasi boleh dibuat bila diperlukan, tetapi fitur aktif tidak boleh diimplementasikan sebelum fase resmi.

### 4. Prioritas Eksekusi Fase 3A

1. Dompet: detail, tambah, edit.
2. Transaksi: history dan detail.
3. Analytics: laporan ringkasan, pie chart, bar chart.
4. Bills: list, kalender, tambah, detail.
5. Debt: list, tambah, detail.
6. Planning: detail, tambah, target lunas.
7. Profile: edit profil, ubah PIN, tema, about.
8. KPR: history dan detail hasil.

---

## Fase 3B: State Management (Riverpod Core) [PENDING]

Menghidupkan interaksi UI dan manajemen status aplikasi menggunakan Riverpod tanpa dependensi database eksternal.

- [ ] 1. Mengonfigurasi `ProviderScope` secara global pada root aplikasi.
- [ ] 2. Membangun kelas `State` yang immutable untuk setiap fitur utama.
- [ ] 3. Mengintegrasikan UI Kategori B dengan `AsyncValue` untuk menangani loading, error, dan success placeholder.

---

## Fase 3C: Arsitektur Data & Domain Layers [PENDING]

Membangun fondasi Clean Architecture murni sesuai `MASTER_DOCUMENT.md`.

- [ ] 1. Membuat rancangan data models (`UserModel`, `TransactionModel`, `WalletModel`, `BillsModel`, `DebtModel`).
- [ ] 2. Membangun lapisan domain (`Entities` dan `Use Cases`).
- [ ] 3. Membangun lapisan data (`Repositories` dan `DataSources`).

---

## Fase 3D: Integrasi Real-time Backend (Supabase) [PENDING]

Menghubungkan data aplikasi ke Supabase.

- [ ] 1. Menghubungkan aplikasi ke basis data Supabase menggunakan flavor development.
- [ ] 2. Mengaktifkan autentikasi keamanan (Email/Password & Google Sign-In) serta Row Level Security (RLS).
- [ ] 3. Mengaktifkan CRUD real-time untuk modul Transaksi, Dompet, Tagihan, dan Utang-Piutang.
- [ ] 4. Offline UX Guard: mengintegrasikan `connectivity_plus` dengan Riverpod untuk skeleton/shimmer loading dan persistent offline banner.

---

## Fase 3E: Advanced AI Features & Extras [PENDING]

Mengimplementasikan kecerdasan buatan dan fitur lanjutan.

- [ ] 1. AI Scanner (OCR): implementasi itemized parsing untuk memecah struk menjadi item modular.
- [ ] 2. AI Voice Input: implementasi Speech-to-Text bawaan Android, rule-based parser lokal, dan AI text parser sebagai fallback untuk kalimat ambigu. Hasil wajib masuk draft dan dikonfirmasi user sebelum disimpan.
- [ ] 3. Extras: ekspor laporan (PDF/CSV setup) dan push notifications.
