# ROADMAP — Proyek Finansia & Status

Dokumen ini mencerminkan peta jalan eksekusi taktis aplikasi Finansia. Status setiap fase dikunci dan diaudit secara ketat berdasarkan aturan **MASTER_DOCUMENT_v2.0.0**.

---

## Fase 1: Inisialisasi & Fondasi 🔒 [LOCKED]
Fase dasar penyiapan arsitektur global proyek.
- [x] 1. Membuat Project Flutter baru (`flutter create finansia_app`).
- [x] 2. Membangun struktur folder Clean Architecture dasar berbasis *Feature First*.
- [x] 3. Mengatur Environment Variables (`.env.development`, `.env.production`) dan dependensi utama (`pubspec.yaml`).
- [x] 4. Menerapkan Design System global, pengaturan tema warna awal, dan standar lokalisasi (ARB).

---

## Fase 2: Core UI Slicing 🔒 [LOCKED]
Pembuatan antarmuka visual murni (*Frontend Slicing*) untuk halaman-halaman utama MVP.
- [x] 1. Modul 1: Splash Screen & Onboarding Page.
- [x] 2. Modul 2: Authentication & Security UI (Login, Register, Setup PIN, Biometric Guard).
- [x] 3. Modul 3: Dashboard & Main Layout (Bottom Navigation Bar, 8 Menu Aksi Cepat, Promo Banner Carousel).
- [x] 4. Modul 4 & 5: UI Manajemen Dompet (Wallet List Card) & Form Transaksi Cerdas 3-in-1 (Pemasukan, Pengeluaran, Transfer).
- [x] 5. Modul 7: UI Simulasi KPR 240 Bulan (Kalkulator Amortisasi Flat/Fixed).
- [x] 6. Modul 6: UI Smart Bottom Sheet untuk pemicu AI Scanner.
- [x] 7. Modul 8 & 9: UI Halaman Perencanaan (Target Tabungan Card) & UI Halaman Profil Saya.

---

## Sprint Refactor: Pembekuan Arsitektur 🟡 [CURRENT WORK]
Siklus pembersihan dan penyamaan pola pemrograman global sebelum melangkah ke pembuatan layar baru.
- [ ] 1. **Shared Component Sweep:** Mengganti seluruh `CircleAvatar` (termasuk pada Header Dashboard) menjadi komponen terpusat `AppAvatar`.
- [ ] 2. **Formatter Centralization:** Menyapu bersih seluruh fungsi format Rupiah lokal/statis dan memusatkannya ke `CurrencyFormatter.rupiah()` di folder `shared/utils/`.
- [ ] 3. **Theme Consistency Guard:** Menghapus seluruh warna *hardcode* (`Colors.green`, `Colors.grey`, dsb) dan memetakannya secara presisi ke variabel `AppColors`.
- [ ] 4. **Mock Data Isolation:** Mengisolasi seluruh object *list data dummy* keluar dari fungsi `build()` atau memindahkannya ke direktori `presentation/mock/` masing-masing fitur.
- [ ] 5. **UI Cleanup (Online-Only Alignment):** Menghapus menu turunan "Backup Data ke Cloud" pada `ProfilePage` karena aplikasi mengadopsi arsitektur *Online-Only*.
- [ ] 6. **TODO Standardization:** Menyeragamkan seluruh format komentar tugas menjadi satu pola standar: `// TODO(Fase 3): [Deskripsi Tugas]`.

---

## Fase 3A: UI Complete (Melengkapi 100% Layar Turunan) ⏳ [PENDING]
Menuntaskan seluruh sisa antarmuka sekunder agar seluruh alur aplikasi dapat diklik dari ujung ke ujung secara utuh menggunakan *Dummy Navigation*.

### 1. Kategori A: UI Stabil
- [ ] Detil Dompet, Form Tambah Dompet Baru, dan Form Edit Saldo Dompet.
- [ ] Form Tambah Target Tabungan Baru dan Halaman Riwayat Target Lunas.
- [ ] Halaman Edit Profil Pengguna, Halaman Ubah PIN Keamanan, dan Halaman Tentang Finansia (About).
- [ ] Modul Utang-Piutang: Halaman List Utang-Piutang Aktif dan Form Pencatatan Utang Baru.
- [ ] Modul Tagihan & Langganan: Halaman List Tagihan Aktif, Kalender Jatuh Tempo, dan Form Tambah Pengeluaran Berulang (Subscriptions).

### 2. Kategori B: UI Semi-Dinamis
- [ ] Halaman Analytics / Laporan Keuangan Menyeluruh (Pie Chart Ringkasan & Bar Chart Tren Bulanan statis menggunakan *placeholder library*).
- [ ] Halaman Riwayat Transaksi Lengkap (Filter & Search Layout) dan Halaman Detil Transaksi.
- [ ] Halaman Riwayat Simulasi KPR dan Layar Hasil Akhir Kalkulasi Amortisasi.

---

## Fase 3B: State Management (Riverpod Core) ⏳ [PENDING]
Menghidupkan interaksi UI dan manajemen status aplikasi menggunakan Riverpod tanpa dependensi database eksternal.
- [ ] 1. Mengonfigurasi `ProviderScope` secara global pada root aplikasi.
- [ ] 2. Membangun kelas `State` yang *immutable* untuk setiap fitur utama.
- [ ] 3. Mengintegrasikan UI Kategori B dengan `AsyncValue` untuk menangani *Loading, Error,* dan *Success State Placeholder*.

---

## Fase 3C: Arsitektur Data & Domain Layers ⏳ [PENDING]
Membangun fondasi *Clean Architecture* murni (Sesuai Bab 5 MASTER_DOCUMENT).
- [ ] 1. Membuat rancangan Data Models (`UserModel`, `TransactionModel`, `WalletModel`, `BillsModel`, `DebtModel`).
- [ ] 2. Membangun lapisan *Domain Layer* (Kontrak *Entities* & *Use Cases* bisnis aplikasi yang independen).
- [ ] 3. Membangun lapisan *Data Layer* (Implementasi *Repositories* & *DataSources*).

---

## Fase 3D: Integrasi Real-time Backend (Supabase) ⏳ [PENDING]
Menghubungkan urat nadi data aplikasi langsung ke infrastruktur awan Supabase.
- [ ] 1. Menghubungkan aplikasi ke basis data Supabase menggunakan Flavor Development.
- [ ] 2. Mengaktifkan sistem Autentikasi Keamanan (Email/Password & Google Sign-In) serta Row Level Security (RLS).
- [ ] 3. Mengaktifkan fungsi CRUD *Real-time online* untuk modul Transaksi, Dompet, Tagihan, dan Utang-Piutang.
- [ ] 4. **Offline UX Guard:** Mengintegrasikan `connectivity_plus` dengan Riverpod untuk otomatis menampilkan *Skeleton/Shimmer Loading* dan *Persistent Offline Banner* (Merah/Hitam) di bagian bawah layar saat internet terputus.

---

## Fase 3E: Advanced AI Features & Extras ⏳ [PENDING]
Mengimplementasikan kecerdasan buatan utama Finansia.
- [ ] 1. **AI Scanner (OCR):** Implementasi logika *Itemized Parsing* untuk memecah struk belanja menjadi baris item modular dan otomatisasi multi-kategori.
- [ ] 2. **AI Voice Input:** Implementasi *Speech-to-Text* lokal dan logika *Rule-Based Engine* tokenless untuk mengekstrak suara menjadi form transaksi otomatis.
- [ ] 3. **Lainnya:** Implementasi fitur Ekspor Laporan (PDF/CSV Setup) dan sistem *Push Notifications*.