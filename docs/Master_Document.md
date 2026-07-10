# MASTER_DOCUMENT_v2.0.0

## BAB 1 — Informasi Dokumen
- **Document Name:** MASTER_DOCUMENT
- **Project Name:** Finansia
- **Tagline:** Kelola Keuangan Lebih Cerdas
- **Version:** 2.0.0 (Architecture Freeze & Phase 3A Update)
- **Status:** Fase 2 Selesai -> Menuju Sprint Refactor & Fase 3A (UI Complete)
- **Document Type:** Software Requirements Specification (SRS) & Software Design Document (SDD)
- **Architecture:** Feature First + Clean Architecture + Shared Components
- **Framework:** Flutter Stable (Material 3)
- **State Management:** Riverpod
- **Backend:** Supabase

Dokumen ini adalah **Single Source of Truth**. Segala implementasi kode, penamaan, struktur, dan keputusan fitur wajib tunduk pada dokumen ini.

---

## BAB 2 — Peta Jalan Pengembangan (Hybrid Approach Roadmap)
Pengembangan Finansia tidak lagi linier (UI -> Backend), melainkan mengadopsi pendekatan *Hybrid* (Feature Complete -> Backend Complete) untuk meminimalisasi *refactor* besar.

- **Fase 1: Inisialisasi & Fondasi** 🔒 [LOCKED]
- **Fase 2: Core UI Slicing** 🔒 [LOCKED]
- **Sprint Refactor (Architecture Freeze):** 🟡 [CURRENT]
  Penyamaan pola kode, implementasi Shared Components (`AppAvatar`, `CurrencyFormatter`), merapikan tema warna, dan mengisolasi Mock Data.
- **Fase 3A (UI Complete):** ⏳ 
  Penyelesaian UI untuk seluruh *sub-module* Kategori A dan B (Detail Dompet, Edit Profil, Utang-Piutang, Laporan, Tagihan).
- **Fase 3B (State Management):** ⏳ Memasang Riverpod di seluruh aplikasi.
- **Fase 3C (Repository & Clean Arch):** ⏳ Pembuatan Data Layer & Domain Layer.
- **Fase 3D (Backend Supabase):** ⏳ Autentikasi, Database, RLS.
- **Fase 3E (Advanced AI & Fitur Ekstra):** ⏳ OCR Itemized Parsing, AI Voice.

---

## BAB 3 — Screen & Feature Inventory Matrix
Seluruh layar UI di Finansia diklasifikasikan ke dalam 3 kategori. Pada **Fase 3A**, developer wajib menyelesaikan Kategori A dan B terlebih dahulu sebelum masuk ke Backend.

### Kategori A: UI Stabil (Wajib diselesaikan di Fase 3A)
Layar yang UI-nya statis dan tidak mengubah *layout* saat Backend masuk.
- **Dompet:** List Dompet, Detail Dompet, Tambah Dompet, Edit Dompet.
- **Profil:** Edit Profil, Ubah PIN, Pengaturan Tema, Tentang (About).
- **Utang-Piutang & Tagihan:** List Tagihan, Form Tambah Tagihan, List Utang-Piutang.
- **Perencanaan:** Detail Target Tabungan, Form Tambah Target.

### Kategori B: UI Semi-Dinamis (Wajib diselesaikan dengan Mock Data di Fase 3A)
Layar yang datanya dihitung oleh backend, namun layout (grafik/list) tetap harus ada.
- **Laporan (Analytics):** Ringkasan, Pie Chart Dummy, Bar Chart Bulanan.
- **Transaksi:** Histori Transaksi (List), Detail Transaksi.
- **KPR:** History Simulasi, Detail Hasil Kalkulasi.

### Kategori C: Bergantung Backend (Ditunda ke Fase 3D/3E)
Fitur/Layar yang baru bisa dibangun saat library eksternal/backend aktif.
- AI Voice Input UI (Waveform, Recognition State).
- Ekspor Laporan (PDF/CSV Setup).
- Push Notifications.
*(Catatan: Fitur Backup/Restore dan Cloud Sync ditiadakan karena arsitektur 100% Online/Real-time Supabase).*

---

## BAB 4 — Ruang Lingkup Modul Utama (MVP)
1. **Modul Autentikasi & Keamanan:** Login, Register, PIN, Biometric.
2. **Modul Transaksi (3-in-1 Form):** Satu *form* cerdas untuk Input Pemasukan, Pengeluaran, dan Transfer Antar-Dompet.
3. **Modul Manajemen Dompet:** Pelacakan saldo dari berbagai sumber rekening.
4. **Modul Simulasi KPR 240 Bulan:** Kalkulator amortisasi bunga flat/fixed.
5. **Modul AI Scanner (Itemized Parsing):** Memindai struk, membaca *item per item* (bukan hanya total), dan otomatis mengkategorikan pengeluaran.
6. **Modul Tagihan & Langganan:** Pelacakan pengeluaran berulang (Netflix, Internet, Listrik) dengan notifikasi jatuh tempo.
7. **Modul Utang-Piutang:** Pencatatan utang-piutang personal dengan batas waktu pembayaran.
8. **Modul Perencanaan:** Target tabungan dengan visualisasi *progress bar*.
9. **Modul AI Voice Input:** Mencatat transaksi hanya dengan berbicara bahasa natural.

---

## BAB 5 — Standar Arsitektur (Feature First + Clean Architecture)
Aplikasi dibagi berdasarkan **Fitur**, bukan berdasarkan tipe file (seperti MVC tradisional).

```text
lib/
├── core/                 # Tema, Routing, Konstanta Global, API Network
├── shared/               # Widget Reusable lintas-fitur & Utilitas Global
│   ├── presentation/widgets/app_avatar.dart
│   └── utils/currency_formatter.dart
└── features/
    ├── authentication/
    ├── dashboard/
    ├── transaction/
    ├── wallet/
    ├── planning/
    ├── profile/
    ├── bills/            # Modul Tagihan & Langganan
    ├── debt/             # Modul Utang-Piutang
    └── scanner/
```
*(Catatan: Setiap fitur di dalam folder `features/` harus memiliki sub-folder: `data/`, `domain/`, dan `presentation/`)*

---

## BAB 6 — Shared Components & Aturan Clean Code (PENTING)
Aturan ini **mutlak** dan wajib ditaati untuk mencegah *Technical Debt*.

1. **Abstraksi Avatar (`AppAvatar`)**
   - **Wajib:** Menggunakan widget global `AppAvatar(gender: UserGender.male, imageUrl: null)`.
   - **Dilarang:** Memanggil `SvgPicture.asset` atau `Image.asset` secara langsung untuk foto profil di layar mana pun.
2. **Format Mata Uang (`CurrencyFormatter`)**
   - **Wajib:** Menggunakan `CurrencyFormatter.rupiah(value)`.
   - **Dilarang:** Melakukan format Rp secara manual (misal: `toStringAsFixed`) di UI.
3. **Type Safety (Penggunaan Enum)**
   - **Wajib:** Menggunakan `enum` untuk state yang pasti (contoh: `UserGender`, `TransactionType`).
   - **Dilarang:** Menggunakan tipe `String` secara *hardcode* (`if (gender == 'male')`).
4. **Isolasi Mock Data**
   - **Wajib:** Memisahkan data statis (*dummy*) ke folder `presentation/mock/` atau meletakkannya di luar fungsi `build()`.
   - **Dilarang:** Membuat/mengalokasikan object *list data dummy* langsung di dalam `build()`.
5. **Dumb UI (UI "Bodoh")**
   - Lapisan *Presentation* (Widget) dilarang mengambil data sendiri dari database atau melakukan perhitungan matematis kompleks. UI hanya menerima state/model dan merendernya.

---

## BAB 7 — Standar UI/UX & Design System
- **Warna Identitas Utama:** Menggunakan `AppColors.primary` (dan turunannya di `AppColors`), dilarang menggunakan warna standar bawaan Material seperti `Colors.green` atau `Colors.grey`.
- **Tema:** *Light Mode* sebagai *default* MVP. (Dark Mode dapat disiapkan dengan variabel).
- **Ikonografi:** Material 3 Icons bulat (*Rounded*).
- **Format:** Segala nilai uang wajib berformat tanpa desimal kecuali krusial (Rp 10.000, bukan Rp 10.000,00).

---

## BAB 8 — State Management (Riverpod)
- Wajib menggunakan `flutter_riverpod` dengan fitur terbaru (Dart 3.x dan AsyncValue).
- State harus direpresentasikan dalam bentuk kelas `State` yang *immutable* (menggunakan *package* seperti `freezed` atau *sealed classes*).

---

## BAB 9 — Routing & Navigasi
- Pada Fase 3A ke atas, wajib bermigrasi atau menggunakan pola *Declarative Routing* (direkomendasikan `go_router`) agar mempermudah penanganan *Nested Navigation*, *Deep Linking*, dan *Auth Guard* (Redirect pengguna yang belum login).

---

## BAB 10 — Arsitektur Online-Only (Real-time Supabase) & Offline UX
- Aplikasi Finansia didesain sebagai aplikasi **Online-Only**. Aplikasi mensyaratkan koneksi internet aktif untuk memproses transaksi.
- Seluruh data langsung dikirim dan ditarik dari database **Supabase** secara *real-time*.
- **Tidak ada database lokal** (seperti SQLite/Isar/Hive) untuk caching transaksi kompleks, tidak ada mode offline, dan **tidak ada fitur Backup/Restore manual** (data otomatis aman di infrastruktur cloud Finansia).
- **Offline UX Standard:** Apabila koneksi internet terputus, aplikasi dilarang menampilkan layar error bawaan (Crash/Exception). Aplikasi wajib menampilkan **Skeleton/Shimmer Loading** pada area data, dan memunculkan **Persistent Banner berwarna Merah/Hitam** di bagian bawah layar dengan teks "Offline"