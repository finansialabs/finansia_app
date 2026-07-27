# 04_ARCHITECTURE

**Version:** 2.1.0 (Updated - Shared Folder Structure Aligned)  
**Status:** LOCKED & ACTIVE  
**Target Readers:** Autonomous AI Development Agents (Codex, Claude Code, Gemini VS Code Workspace)  
**Single Source of Truth (SSOT):** Cetak Biru Struktur Folder & Regulasi Lapisan Clean Architecture

---

## BAB 1: Pilar Utama Arsitektur Finansia

Seluruh pengembangan layar (*screen*) dan komponen baru di dalam proyek Finansia **WAJIB** mematuhi dua pilar arsitektur utama secara mutlak:

1. **Clean Architecture Separation:** Pemisahan fungsional secara kaku antara komponen antarmuka pengguna (*Presentation*), aturan dan logika bisnis inti murni (*Domain*), serta gerbang integrasi data eksternal (*Data*).
2. **Feature-First Directory Pattern:** Pengelompokan berkas kode sumber berdasarkan fungsionalitas modul atau nama fitur secara mandiri. Proyek ini menolak keras pendekatan pola *Layer-First* tradisional yang menyatukan seluruh komponen halaman di dalam satu folder global seperti `lib/pages/` atau `lib/models/`.

### 1.1 Aturan Emas Ketergantungan (The Dependency Rule)
Arah ketergantungan kode program **WAJIB** mengalir satu arah menuju ke dalam, yaitu berpusat pada lapisan **Domain**.
* Lapisan `Presentation` diperbolehkan bergantung pada lapisan `Domain`.
* Lapisan `Data` diperbolehkan bergantung pada lapisan `Domain`.
* Lapisan `Domain` **DILARANG HARDCODE** memiliki ketergantungan atau mengimpor komponen apa pun dari lapisan `Presentation` maupun lapisan `Data`. Lapisan Domain harus tetap murni, agnostik, dan tidak terpengaruh oleh kerangka kerja UI Flutter maupun infrastruktur basis data Supabase.

---

## BAB 2: Standardisasi Pohon Direktori (Directory Tree Specification)

AI Agents **WAJIB** menempatkan setiap berkas `.dart` baru dengan memetakan posisinya secara presisi pada struktur pohon direktori global berikut:

    lib/
    ├── core/                       # Komponen inti aplikasi (Agnostik terhadap Fitur)
    │   ├── constants/              # Variabel konstan lingkungan, API Keys, rute dasar
    │   ├── errors/                 # Standar Failure & Exception Objek global
    │   ├── l10n/                   # Localization files (.arb)
    │   ├── theme/                  # AppColors dan AppTheme
    │   └── utils/                  # Utilitas murni global (contoh: CurrencyFormatter)
    │
    ├── shared/                      # Single Source of Truth Visual Aplikasi
    │   ├── design_system/           # Token Desain Terpusat (Colors, Typography)
    │   │   ├── colors.dart          # (Referensi ke core/theme/app_colors.dart)
    │   │   └── typography.dart       # Kelas Token Tipografi AppTypography
    │   └── presentation/           # Shared Components (Stateless Dumb)
    │       └── widgets/
    │           ├── app_avatar.dart
    │           ├── app_back_button.dart
    │           ├── app_balance_hero_card.dart
    │           ├── app_clipped_sheet.dart
    │           ├── app_confirmation_dialog.dart
    │           ├── app_glass_icon_button.dart
    │           ├── app_glass_surface.dart
    │           ├── app_segmented_control.dart
    │           └── offline_banner.dart
    │
    └── features/                   # [FEATURE-FIRST DIRECTORY ROOT]
        ├── auth/                   # Modul Autentikasi Pengguna
        ├── dashboard/              # Modul Halaman Utama Dashboard
        └── wallet/                 # Contoh Penerapan Implementasi Fitur Wallet
            ├── presentation/       # LAPISAN PRESENTASI (UI & State)
            │   ├── pages/          # Smart Parent Halaman Utama
            │   ├── widgets/        # Dumb Child UI khusus modul ini
            │   └── providers/      # Riverpod State Controller / Notifier
            │
            ├── domain/             # LAPISAN DOMAIN (Bisnis Murni)
            │   ├── entities/       # Objek bisnis murni bebas anotasi JSON
            │   ├── repositories/   # Kontrak abstrak antarmuka Data Layer
            │   └── usecases/       # Orkestrasi alur logika bisnis tunggal
            │
            └── data/               # LAPISAN DATA (Infrastruktur & Sumber Data)
                ├── models/         # DTO / Data Transfer Object (Serialisasi JSON)
                ├── datasources/    # Implementasi query langsung ke Supabase
                └── repositories/   # Implementasi konkret dari kontrak Domain

---

## BAB 3: Protokol Kaku & Tanggung Jawab Tiap Lapisan

Seluruh AI Agents wajib membatasi ruang lingkup penulisan logika program sesuai dengan batasan baku pada masing-masing lapisan berikut:

### 3.1 Lapisan Presentasi (Presentation Layer)
* **Tanggung Jawab:** Merender visualisasi antarmuka berdasarkan data *state* saat ini dan meneruskan aksi ketukan pengguna (*user interaction*) ke lapisan kontrol status.
* **Regulasi:** * **WAJIB** mengimplementasikan arsitektur *Parent Data Injection* (Smart Parent & Dumb Child).
  * Komponen layar utama (*Pages*) bertindak sebagai *Smart Component* yang memegang kendali injeksi data.
  * Komponen kartu atau baris item (*Widgets*) bertindak sebagai *Dumb Component* (`StatelessWidget`) yang pasif menerima pasokan data bersih.
  * Pola visual yang digunakan lintas fitur atau direncanakan untuk digunakan kembali **WAJIB** dibuat sebagai komponen pada `shared/presentation/widgets/`; halaman fitur hanya memasok konten, state, dan callback.
  * **DILARANG KERAS** menyuntikkan atau memanggil fungsi basis data Supabase Client (`Supabase.instance.client`) langsung di dalam komponen UI.

### 3.2 Lapisan Domain (Domain Layer)
* **Tanggung Jawab:** Mengamankan aturan bisnis inti aplikasi keuangan Finansia secara deterministik.
* **Regulasi:**
  * Berkas entitas (`entities/`) **DILARANG** mengimpor package data eksternal atau menggunakan kelas anotasi otomatis seperti `@JsonSerializable` atau metode `fromJson / toJson`.
  * Setiap berkas Use Case (`usecases/`) **HANYA BOLEH** mengeksekusi satu fungsionalitas bisnis tunggal (*Single Responsibility Principle*) dengan memanfaatkan metode pemicu bawaan Dart (`call()`).

### 3.3 Lapisan Data (Data Layer)
* **Tanggung Jawab:** Mengelola transaksi payload mentah, konversi objek, dan komunikasi ke jaringan luar.
* **Regulasi:**
  * Berkas Model (`models/`) bertindak sebagai *Data Transfer Object* (DTO) yang bertanggung jawab penuh atas konversi payload dari Supabase.
  * **WAJIB** menyediakan metode fungsi pemetaan (*Mapper Standard*) untuk mengubah kelas objek Data Model menjadi kelas objek Domain Entity sebelum melemparkan data ke lapisan Use Case.

---

## BAB 4: Arsitektur Data Pipeline & Penanganan Bug (Error Handling)

Untuk menjamin kestabilan transaksi keuangan tanpa risiko aplikasi mati mendadak, Finansia mengunci alur pipa data (*Data Flow Pipeline*) secara linier menggunakan pola **Result Pattern**:

    Supabase Stream [ Mentah JSON ]
             │ (Layer: Datasource)
             ▼
    Data Model DTO [ JSON Serialized Objek ]
             │ (Layer: Data Repository via Mapper Standard)
             ▼
    Domain Entity Objek [ Data Bersih Agnostik ]
             │ (Layer: Domain Wrapped inside Result Pattern)
             ▼
    Result<Either<Failure, Entity>> [ Dikonsumsi State Provider ]
             │ (Layer: Presentation via AsyncValue Binding)
             ▼
    UI Layout Screen [ Render Loading / Error / Data Sukses ]

### 4.1 Standar Pengamanan Result Pattern
* Seluruh fungsi penarikan data pada Data Layer **DILARANG** membiarkan *Exception* bocor lolos langsung menembus hingga ke lapisan UI.
* Lapisan Data Repository **WAJIB** menangkap seluruh kegagalan koneksi jaringan menggunakan blokir `try-catch`, mengonversinya menjadi objek `Failure` global (contoh: `NetworkFailure`, `ServerFailure`), lalu membungkusnya ke dalam struktur kembalian `Either<Failure, T>` sebelum dikirimkan ke Use Case.

---

## BAB 5: Spesifikasi State Management & Routing Framework

### 5.1 Riverpod State Management Specification
* Manajemen status aplikasi dikunci menggunakan kerangka kerja `flutter_riverpod`.
* Seluruh data status (*State*) yang dikelola oleh State Provider **WAJIB** bersifat *Immutable* (tidak dapat diubah setelah diinisialisasi).
* Manipulasi perubahan status dilarang menggunakan operasi penugasan variabel langsung, melainkan harus menggunakan metode fungsional penyalinan objek baru (`state = state.copyWith(...)`) memanfaatkan generator otomatis kelas `freezed`.
* Rendering status asinkron (proses memuat data) di layer UI **WAJIB** menggunakan pemetaan metode `state.when(...)` atau ekstensi `AsyncValue` untuk menangani status `loading`, `error`, dan `data` secara eksplisit dan aman.

### 5.2 Declarative Routing Engine (`go_router`)
* Seluruh mekanisme perutean halaman, penanganan navigasi mendalam (*Deep Linking*), pencabangan navigasi bawah (*Stateful Shell Branches*), dan gerbang pengaman autentikasi (*Auth Redirect Guards*) dikelola terpusat menggunakan package **`go_router`**.
* Lapisan logika bisnis di Domain Layer dan lapisan Data Layer **DILARANG** mengetahui eksistensi atau mengimpor parameter dari objek `BuildContext` navigasi antarmuka. Navigasi dikendalikan penuh oleh status reaktif di lapisan presentasi.
