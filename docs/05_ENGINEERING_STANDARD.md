# 05_ENGINEERING_STANDARD

**Version:** 2.1.0 (Updated - Shared Folder Structure Aligned)  
**Status:** LOCKED & ACTIVE  
**Target Readers:** Autonomous AI Development Agents (Codex, Claude Code, Gemini VS Code Workspace)  
**Single Source of Truth (SSOT):** Standar Sintaksis, Penamaan, Logika, Pemrograman, dan Pengujian Proyek Finansia

---

## BAB 1: Konvensi Penamaan Global (Global Naming Conventions)

Seluruh berkas dan simbol di dalam repositori Finansia wajib mengikuti aturan penamaan kaku ini untuk memastikan konsistensi pemindaian semantik oleh Agen AI:

### 1.1 Berkas dan Direktori (Files & Directories)
* Seluruh nama file dan nama folder **WAJIB** menggunakan format **snake_case** (huruf kecil semua, dipisahkan garis bawah). Contoh: `wallet_card.dart`, `dashboard_page.dart`, `add_transaction_usecase.dart`.
* Nama folder fitur harus merepresentasikan nama domain fitur tunggal. Contoh: `features/wallet/`.

### 1.2 Kelas dan Widget (Classes & Widgets)
* Seluruh deklarasi nama kelas, komponen Widget, struktur Enum, Mixin, dan Interface abstrak **WAJIB** menggunakan format **PascalCase**. Contoh: `class WalletCard extends StatelessWidget`, `enum WalletType`.
* Widget halaman penuh (*Screen Component*) wajib diakhiri dengan sufiks `Page`. Contoh: `DashboardPage`, `ProfilePage`.
* Widget komponen kecil (*Shared/Child Component*) wajib diakhiri dengan sufiks `Widget` atau deskripsi bentuknya. Contoh: `WalletBalanceCard`, `PrimaryButton`.

### 1.3 Variabel, Fungsi, dan Parameter (Variables, Functions, & Parameters)
* Seluruh nama variabel lokal, properti kelas, nama fungsi, argumen metode, dan parameter kontrol status **WAJIB** menggunakan format **camelCase**. Contoh: `final double availableBalance`, `void updateWalletBalance(double newAmount)`.

### 1.4 Nilai Tetap dan Konstanta (Constants & Env)
* Nilai statis, konstanta global, kunci enkripsi, dan token warna kaku **WAJIB** menggunakan format **SCREAMING_SNAKE_CASE** (huruf kapital semua, dipisahkan garis bawah) atau dibungkus di dalam kelas token PascalCase yang propertinya statis `camelCase`. Contoh: `const String BACKEND_VERSION = '2.0.0'`, `static const Color cardBackground = Color(0xFF1A202C)`.

---

## BAB 2: Standar Implementasi Logika Manajemen Status (Riverpod Framework)

Manajemen status aplikasi dikunci menggunakan kerangka kerja `flutter_riverpod` dengan memanfaatkan kapabilitas modern Dart 3.x secara disiplin.

### 2.1 Pola Immutability Mutlak
* Seluruh kelas status (*State Objects*) yang dikelola oleh Riverpod **DILARANG** diubah variabel nilainya secara langsung (*mutable assignments*).
* Modifikasi data *state* **WAJIB** dilakukan secara fungsional melalui pembuatan objek baru menggunakan metode penyalinan variabel (`state = state.copyWith(...)`) yang kodenya dihasilkan otomatis oleh package `freezed` atau struktur `sealed classes`.

### 2.2 Regulasi Penanganan Data Asinkron (AsyncValue Binding)
* Proses penarikan data dari server Supabase ke dalam State Notifier **WAJIB** direpresentasikan menggunakan objek pembungkus aman `AsyncValue`.
* Di lapisan presentasi antarmuka UI, pembongkaran data `AsyncValue` **WAJIB** dieksekusi secara eksplisit menggunakan penanganan metode kaku `.when()` atau ekstensi reaktif `.maybeWhen()` untuk memetakan rute layout pada tiga kondisi mutlak:
    1. `data:` Kondisi ketika objek entity berhasil disajikan secara utuh.
    2. `loading:` Menampilkan shimmer/skeleton loader abu-abu tipis (atau memicu banner offline jika internet terputus).
    3. `error:` Menangkap ralat dan mengarahkannya ke antarmuka penanganan kesalahan.

---

## BAB 3: Standar Penanganan Galat & Sistem Telemetri (Error Handling & Telemetry)

Aplikasi Finansia menolak keras kebocoran ralat mentah dari server langsung menyembur ke permukaan layar pengguna.

### 3.1 Implementasi Result Pattern (fpdart Engine)
* Seluruh fungsi eksekusi penarikan data pada layer Data Layer (`datasources/` dan `repositories/`) **DILARANG** mengembalikan nilai objek mentah atau membiarkan blok ralat jebol ke atas.
* Lapisan repositori **WAJIB** menangkap seluruh ralat menggunakan intervensi blokir `try-catch`, mengonversi *Exception* menjadi objek warisan kelas `Failure` global (contoh: `ServerFailure`, `NetworkFailure`), lalu mengembalikan data yang dibungkus rapi dalam struktur fungsional **`Either<Failure, T>`**.
* Lapisan usecase meneruskan objek `Either` tersebut ke lapisan kontrol status presentasi tanpa membongkar isinya.

### 3.2 Pemetaan Log Telemetri Skala Enterprise
* **Sentry SDK Engine:** Apabila Use Case menangkap kegagalan yang berkategori *Critical Severity Fault* (seperti kegagalan validasi tanda tangan digital transaksi, desinkronisasi fatal Supabase RLS), payload log kesalahan beserta baris jejak runtunan kode (*stack trace*) **WAJIB** dikirimkan secara otomatis dan senyap ke dasbor pemantau **Sentry**.
* **Firebase Crashlytics:** Digunakan khusus pada level kode *native compilation wrapper* untuk mendeteksi ralat fatal yang menyebabkan aplikasi mati mendadak (*native crash reporting*) pada sub-sistem Android/iOS.

---

## BAB 4: Standar Desain Komponen & Pola Pemrograman UI/UX

Menghilangkan anomali visual tidak stabil (*Anti-Dribbble Syndrome*) dengan mengunci aturan performa rendering Flutter.

### 4.1 Disiplin Reusability Komponen UI (DRY & Shared Component First)
* Jika sebuah pola visual layout muncul dan digunakan oleh minimal dua sub-modul layar terpisah, komponen tersebut **WAJIB** diekstrak keluar dari folder widgets lokal fitur dan dilebur menjadi *Shared Component* di dalam folder global `lib/shared/presentation/widgets/`. Contoh: `AppAvatar`, `PrimaryButton`, `CurrencyFormatter`.

### 4.2 Optimisasi Pemakaian Konstruktor Const
* Seluruh komponen visual Dumb Widgets yang nilainya bersifat statis atau token warnanya tidak berubah sepanjang siklus aplikasi **WAJIB** dideklarasikan menggunakan kata kunci instansiasi `const` pada level konstruktor. Hal ini mutlak diperlukan agar mesin *Skia / Impeller Rendering Engine* Flutter dapat melewati proses *re-slicing build graph* yang menguras daya baterai dan memicu *jank* FPS perangkat.

---

## BAB 5: Strategi Pengujian & Kriteria Selesai (Testing & Definition of Done Gate)

Sebelum sebuah berkas atau cabang kode program diperbolehkan masuk melakukan penggabungan (*merge*) ke branch utama repositori, kriteria kualitas di bawah ini wajib dipenuhi secara mandiri melalui otomasi terminal:

### 5.1 Spesifikasi Testing Strategy
* **Domain Unit Testing:** Seluruh berkas use case logika bisnis murni keuangan (seperti kalkulasi rumus amortisasi suku bunga flat/floating pada pinjaman modul KPR) **WAJIB** memiliki cakupan kode pengujian unit (*Unit Test Coverage*) minimal sebesar **80%**. Logika perhitungan dilarang diuji secara manual via layar emulator.
* **Widget Visual Testing:** Komponen *shared* yang berada di bawah direktori `lib/shared/presentation/widgets/` wajib dilengkapi pengujian visual fungsional (*Widget Test*) untuk menjamin kestabilan layout responsif saat resolusi gawai pengguna bergeser.

### 5.2 Gerbang Keluar Kualitas Kaku (Definition of Done Gate Check)
Eksekusi rantai otomasi terminal di komputer lokal developer wajib berstatus sukses secara berurutan:
1. Perintah `dart format .` harus berjalan merapikan seluruh struktur tab dan spasi kode tanpa ralat linter.
2. Perintah pemeriksaan statis `flutter analyze` wajib menghasilkan status keluaran mutlak: **Zero Issues / Zero Warnings**. Keberadaan satu peringatan kecil (*Warning*) otomatis menggagalkan kelayakan tugas dan merge ditolak.
3. Seluruh TODO yang ditinggalkan di dalam kode harus mematuhi format penulisan standar terisolasi: `// TODO(Fase 3): deskripsi pekerjaan`.
