# 01_DECISION_REGISTRY

**Version:** 2.0.0 (Reconstructed & Consolidated)  
**Status:** LOCKED & ACTIVE  
**Target Readers:** Autonomous AI Development Agents (Codex, Claude Code, Gemini VS Code Workspace)  
**Single Source of Truth (SSOT):** Hukum Arsitektur Historis Proyek Finansia

---

## BAB 1: Metadata & Tata Tertib Kontrol Registri

### 1.1 Otoritas Dokumen
Dokumen ini mengonsolidasikan seluruh keputusan arsitektur masa lalu (*Architecture Decision Record*), rekam jejak dekonstruksi dari riwayat diskusi (*History Chat Extraction #001 - #003*), dan modifikasi aturan yang dititahkan langsung oleh Product Owner (PO). Jika terjadi disonansi kognitif atau ketidaksesuaian petunjuk teknis di dalam berkas legacy, dokumen `01_DECISION_REGISTRY.md` ini bertindak sebagai **pemutus hukum tunggal yang bersifat absolut**.

### 1.2 Skema Penomoran Global
Semua keputusan arsitektur diikat menggunakan ID Unik berseri `FIN-ADR-XXX` secara berurutan. Agen AI **DILARANG** mengubah, menimpa, atau mengacak urutan ID penomoran ini demi menjaga rantai pelacakan kode sumber (*traceability matrix*).

---

## BAB 2: Matriks Ringkasan Keputusan Arsitektur

| ID Keputusan | Domain Cakupan | Status Hukum | Sumber Evidence | Tanggal Kunci | Menggantikan / Digantikan Oleh |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **FIN-ADR-001** | Global Architecture | **ACCEPTED** | ADR-001 / MASTER_DOC | 2026-07-10 | - |
| **FIN-ADR-002** | Infrastructure & DB | **ACCEPTED** | MASTER_DOC Bab 10 / SOP | 2026-07-10 | - |
| **FIN-ADR-003** | State Management | **ACCEPTED** | MASTER_DOC Bab 08 | 2026-07-11 | - |
| **FIN-ADR-004** | App Navigation | **ACCEPTED** | MASTER_DOC Bab 09 | 2026-07-11 | - |
| **FIN-ADR-005** | Formatting Utility | **ACCEPTED** | Chat Extraction #001 | 2026-07-12 | - |
| **FIN-ADR-006** | UI State Binding | **ACCEPTED** | Chat Extraction #003 | 2026-07-13 | - |
| **FIN-ADR-007** | UI Slicing Layout | **ACCEPTED** | Chat Extraction #001 | 2026-07-13 | - |
| **FIN-ADR-008** | Visual Wallet Module | **ACCEPTED** | Chat Extraction #003 (PO Veto) | 2026-07-14 | - |
| **FIN-ADR-009** | Asset Management | **SUPERSEDED** | ENGINEERING_STANDARD | 2026-07-14 | Digantikan oleh **FIN-ADR-010** |
| **FIN-ADR-010** | Asset Optimization | **ACCEPTED** | Chat Extraction #003 (PO Veto) | 2026-07-15 | Menggantikan **FIN-ADR-009** |
| **FIN-ADR-011** | Core Dependency | **ACCEPTED** | Chat Extraction #003 (PO Veto) | 2026-07-15 | Pengecualian Refactor Freeze |
| **FIN-ADR-012** | Core AI Architecture | **ACCEPTED** | History ChatGPT | 2026-07-16 | - |
| **FIN-ADR-013** | AI Billing Model | **ACCEPTED** | History ChatGPT | 2026-07-16 | - |
| **FIN-ADR-014** | Telemetry Messaging | **ACCEPTED** | Audit Dokumen Teknis | 2026-07-17 | - |
| **FIN-ADR-015** | Notification Fatigue | **ACCEPTED** | Audit Dokumen Teknis | 2026-07-17 | - |
| **FIN-ADR-016** | Environment Safety | **ACCEPTED** | MASTER_DOC Bab 02 | 2026-07-18 | - |
| **FIN-ADR-017** | Presentation Fail UX | **ACCEPTED** | SOP Bab 04 / Audit Keuangan| 2026-07-18 | - |
| **FIN-ADR-018** | Refactoring Strategy | **ACCEPTED** | ADR-022 / Checklist | 2026-07-19 | - |
| **FIN-ADR-019** | Definition of Done | **ACCEPTED** | ADR-023 / SPRINT_REFACTOR| 2026-07-19 | - |
| **FIN-ADR-020** | Quality Gate | **ACCEPTED** | Definition of Done | 2026-07-19 | - |
| **FIN-ADR-021** | Header Navigation Layout | **ACCEPTED** | Product Owner Direction | 2026-07-30 | - |

---

## BAB 3: Rekonstruksi Kamus Detail Keputusan Arsitektur

### FIN-ADR-001: Clean Architecture & Feature First Pattern
* **Status:** `ACCEPTED`
* **Context:** Proyek Finansia diproyeksikan tumbuh dalam skala Enterprise dengan puluhan sub-modul transaksi, analisis, dan otomasi kecerdasan buatan (AI) jangka panjang.
* **Decision:** Struktur folder **WAJIB** menggunakan pola **Feature First**. Kode dibagi kaku ke dalam sub-folder fitur masing-masing (contoh: `lib/features/wallet/`). Di dalam folder fitur tersebut, pemisahan layer **WAJIB** patuh pada Clean Architecture:
    * `presentation/` : Widget UI, State Providers, Page Controller.
    * `domain/` : Kontrak independen entitas bisnis (`entities/`) dan interaksi logika use case (`usecases/`).
    * `data/` : Implementasi internal penarikan data dari backend (`repositories/` dan `datasources/`).
* **Consequences:** Struktur file menjadi lebih banyak, namun perubahan pada satu fitur dijamin terisolasi tanpa merusak kestabilan fitur lainnya. Agen AI **DILARANG** membuat folder penampung halaman global seperti folder `lib/pages/`.

### FIN-ADR-002: Cloud-First Realtime (Supabase Only Engine)
* **Status:** `ACCEPTED`
* **Context:** Pemeliharaan antrean transaksi lokal (*local offline transaction synchronization queue*) memakan biaya engineering yang tinggi dan rentan terhadap konflik integrasi timestamp data keuangan pengguna.
* **Decision:** Proyek Finansia mengunci mati arsitektur **Strictly Online Only & Realtime**. Mesin basis data utama bersandar penuh pada infrastruktur cloud Supabase Realtime Stream.
* **Consequences:** Aplikasi tidak menyediakan opsi pencadangan (*backup/restore data manual*) di halaman profil karena sinkronisasi berjalan langsung di awan. Konsekuensi UX jika koneksi internet terputus diatur ketat pada hukum terpisah (**FIN-ADR-017**).

### FIN-ADR-003: Centralized State Management (Immutable Riverpod Framework)
* **Status:** `ACCEPTED`
* **Context:** Manajemen state reaktif pada Flutter memerlukan tingkat kestabilan tinggi untuk menampung pembaruan data transaksi secara real-time dari stream Supabase.
* **Decision:** Penggunaan package `flutter_riverpod` dikunci sebagai satu-satunya pengelola status reaktif global. Pemrosesan state **WAJIB** memanfaatkan keunggulan fitur Dart 3.x dan kelas `AsyncValue` untuk menangani status Loading, Error, dan Data secara eksplisit.
* **Consequences:** Seluruh kelas status yang diproduksi **WAJIB** bersifat *Immutable* (tidak dapat diubah setelah diinisialisasi) dengan memanfaatkan generator kode dari package `freezed` atau struktur `sealed classes`.

### FIN-ADR-004: Declarative Routing Framework (`go_router`)
* **Status:** `ACCEPTED`
* **Context:** Navigasi aplikasi skala enterprise membutuhkan kontrol ketat pada aspek keamanan (pintu gerbang pengecekan autentikasi pengguna), tautan mendalam (*deep linking*), serta penanganan struktur navigasi bersarang (*nested navigation layout*).
* **Decision:** Mengimplementasikan pola *Declarative Routing* dengan menggunakan package resmi `go_router`. 
* **Consequences:** Seluruh rute perpindahan layar dikelola terpusat pada layer Presentasi global. Logika bisnis di domain layer **DILARANG** mengetahui eksistensi atau memanggil parameter dari objek `NavigatorContext`.

### FIN-ADR-005: Pemformatan Angka Transaksi & Mata Uang Terpusat
* **Status:** `ACCEPTED`
* **Context:** Temuan audit forensik menunjukkan maraknya inkonsistensi penulisan angka rupiah di berbagai komponen layar akibat developer menulis manipulasi string manual seperti `toStringAsFixed(0)`.
* **Decision:** Seluruh penampilan angka mata uang rupiah di dalam kode program **WAJIB** memanggil fungsi statis terpusat: `CurrencyFormatter.rupiah(double amount)`.
* **Consequences:** Penggunaan penulisan string interpolasi manual secara lokal seperti `Rp $amount` atau `Rp ${value.toString()}` di dalam fungsi `build()` **DILARANG KERAS** dan otomatis menggagalkan *Quality Gate Check*. Format output disepakati murni bulat tanpa angka desimal di belakang koma (contoh: Rp 150.000).

### FIN-ADR-006: UI State Binding via Parent Data Injection
* **Status:** `ACCEPTED`
* **Context:** Ditemukan anomali linter `undefined_named_parameter` dan desinkronisasi rendering komponen anak akibat *child widget* mencoba mengelola state, pengatur waktu (*timer*), atau pengontrol animasi (*animation controller*) secara mandiri.
* **Decision:** Menerapkan arsitektur **Parent Data Injection**. Seluruh komponen visual anak wajib didesain sebagai komponen "bodoh" (*Stateless Dumb Component*). Komponen anak dilarang mengetahui dari mana asal muasal data atau menghitung operasi matematika sisa saldo. Data dikirim bersih via parameter konstruktor induk.
* **Consequences:** Alokasi memori untuk kalkulasi data koleksi list ditarik ke atas dan diselesaikan satu kali secara linier $O(N)$ di dalam metode `initState()` atau fungsi `build()` milik komponen induk cerdas (*Smart Parent Component* seperti `DashboardPage` atau `WalletPage`).

### FIN-ADR-007: Mekanisme Komponen Melayang (Overlapping Layout Standard)
* **Status:** `ACCEPTED`
* **Context:** Penempatan grid menu aksi cepat (`QuickActionGrid`) di atas Dashboard membutuhkan efek melayang presisi yang memotong batas kartu saldo tanpa merusak performa kelancaran fps perangkat.
* **Decision:** Eksekusi pergeseran visual layout melayang **WAJIB** menggunakan widget `Transform.translate(offset: const Offset(0, 32))` yang dikombinasikan dengan struktur tata letak sliver `CustomScrollView`.
* **Consequences:** AI Agents dilarang memanipulasi tinggi elemen secara paksa menggunakan trik tumpukan margin negatif atau padding ekstrim karena metode tersebut memicu malfungsi rendering deteksi sentuhan (*hit-testing boundary framework*) Flutter.

### FIN-ADR-008: Visual Premium Antarmuka Kaca Transparan (Liquid Glass UI Veto)
* **Status:** `ACCEPTED` (Manifes Aturan PO Override atas FDL Rule-01)
* **Context:** Aturan standar *Financial Readability First* melarang penggunaan material dekoratif transparan yang berpotensi mengaburkan kontras angka keuangan. Namun, Product Owner menghendaki sentuhan visual estetika premium tingkat tinggi khusus untuk kartu saldo utama Dashboard.
* **Decision:** Berdasarkan titah hak veto PO, desain **Liquid Glass (Glassmorphism)** resmi disahkan khusus untuk komponen kartu saldo utama (`header_balance_card.dart`). Aturan rincian kotak kecil pemasukan dan pengeluaran harian pada area ini dihapus secara permanen demi minimalisme visual. Opsi pengamanan privasi *Hide Balance* (sembunyikan angka saldo) **WAJIB** tertanam pada widget ini.
* **Consequences:** Efek blur kaca transparan diproduksi menggunakan widget `BackdropFilter` berlapis shadow tipis. Agen AI **DILARANG** menduplikasi efek Liquid Glass ini ke halaman form input transaksi umum demi menjaga performa rendering scroll tetap stabil pada 60/120 fps.

### FIN-ADR-009: Pewarnaan Aset Animasi Dinamis di Runtime Flutter
* **Status:** `DEPRECATED` (Gugur, digantikan penuh oleh **FIN-ADR-010**)
* **Context:** Rencana awal tim engineering adalah mewarnai aset Lottie secara dinamis saat aplikasi berjalan memanfaatkan parameter runtime `LottieDelegates`.
* **Decision:** Memanfaatkan manipulasi warna dinamis via runtime engine Flutter.
* **Consequences:** Dibatalkan total. Pengujian membuktikan metode runtime ini tidak stabil, memicu lonjakan beban CPU (*CPU spikes*), dan sering gagal memetakan rona warna vektor secara presisi pada framework Material 3.

### FIN-ADR-010: Optimisasi Aset Vektor Lottie via Scripting Fisik Pre-Bundling
* **Status:** `ACCEPTED` (Manifes Aturan PO Override)
* **Context:** Menggantikan kegagalan performa pada keputusan **FIN-ADR-009**.
* **Decision:** Berkas animasi JSON Lottie (seperti `scan.json`) **WAJIB** dimodifikasi kode warna internalnya secara fisik langsung pada file mentahnya menjadi warna putih murni `[1, 1, 1, 1]` menggunakan skrip otomasi eksternal (Python) sebelum file didaftarkan masuk ke direktori aset proyek.
* **Consequences:** Aplikasi tidak membuang daya komputasi runtime untuk mewarnai animasi. Flutter merender file JSON yang sudah matang secara instan tanpa beban komputasi tambahan.

### FIN-ADR-011: Pengecualian Pembekuan Arsitektur untuk Dependensi Lottie
* **Status:** `ACCEPTED` (Manifes Aturan PO Override)
* **Context:** Fase *Sprint Refactor* memelihara hukum baku *Architecture Freeze* (Dilarang keras menambah dependensi package baru di luar core UI untuk menjaga stabilitas). Namun, integrasi aset animasi scan AI sangat mendesak.
* **Decision:** Product Owner memberikan pengecualian khusus untuk membuka gerbang instalasi library **`lottie: ^3.1.2`** di dalam berkas `pubspec.yaml`.
* **Consequences:** Package Lottie resmi menjadi bagian dari dependensi core Finansia. Seluruh AI Agents dilarang menambahkan package visual animasi lain selain library ini.

### FIN-ADR-012: Sistem Arsitektur AI Kecerdasan Bertingkat (Layered Intelligence)
* **Status:** `ACCEPTED`
* **Context:** Menghindari pemborosan kuota biaya token API Cloud LLM (seperti OpenAI/Gemini Cloud) secara berlebihan akibat aplikasi menembak jaringan awan untuk setiap pembuatan kalimat kesimpulan analisis harian.
* **Decision:** Arsitektur AI dibagi ke dalam sistem kecerdasan bertingkat (**Layered Intelligence**). Alur data berjalan linier: **Input Pengguna ➔ Rule Engine Lokal (Matematika Pasti) ➔ Modular Structural Parser ➔ Core Financial Engine ➔ Narrative Engine Lokal (Drift DB Matching) ➔ Cloud LLM Fallback Gateway**.
* **Consequences:** Seluruh kalimat narasi analisis harian wajib diproduksi secara offline di dalam perangkat klien dengan mencocokkan kode status Rule Engine ke dalam **Database Template Narasi lokal (menggunakan Drift DB)** yang tersinkronisasi berkala dari Supabase AI CMS. Jaringan API Cloud LLM eksternal dilarang dipanggil kecuali untuk fitur *AI Chat Coach Companion* interaktif dan transaksi ambigu tingkat tinggi.

### FIN-ADR-013: Sistem Akses Kontrol AI Kredit Mingguan
* **Status:** `ACCEPTED`
* **Context:** Pengaturan pembatasan akses fitur AI untuk mengamankan biaya operasional bisnis aplikasi.
* **Decision:** Mengunci model monetisasi berbasis kuota kredit mingguan (**AI Weekly Credits Framework**):
    * *Tier Free:* Kuota ketat 20 kredit per minggu. Akses Scanner OCR terbatas, UI disisipi iklan penyeimbang eCPM.
    * *Tier Lite:* Kuota 60 kredit per minggu. Membuka akses *Narrative Financial Engine* dengan Drift Sync.
    * *Tier Pro Premium:* Kuota tak terbatas (dilengkapi pembatas aman *failsafe* FUP 200 kredit per minggu untuk mencegah serangan bot/abuse server). Membuka fitur ramalan arus kas (*AI Forecast*), form suara (*Voice Automation*), dan *Financial Coach Chat*.
* **Consequences:** Logika pembatasan dan sisa kredit wajib divalidasi langsung oleh sistem klien setiap kali fungsi pemindaian OCR atau pengenalan suara diaktifkan.

### FIN-ADR-014: Batasan Durasi Otomasi Voice Input Fitur Form Cerdas 3-in-1
* **Status:** `ACCEPTED`
* **Context:** Perintah pengenalan suara (*AI Voice Input*) yang terlalu panjang memakan memori pemrosesan audio lokal dan membakar token API pengenalan bahasa secara tidak terkontrol.
* **Decision:** Menetapkan batas durasi keras (*Hard Limit Duration*) untuk perekaman suara audio lokal: Maksimal **30 detik** untuk pengguna tier *Free* dan *Lite*, serta maksimal **60 detik** untuk pengguna tier *Pro Premium*.
* **Consequences:** Komponen perekam suara pada presentasi layer wajib dilengkapi pengingat visual waktu mundur otomatis (*countdown timer*) yang otomatis memutus rekaman dan memicu fungsi parsing ketika batas detik tercapai.

### FIN-ADR-015: Telemetry Otomatisasi & Pelaporan Crash Skala Enterprise
* **Status:** `ACCEPTED`
* **Context:** Memastikan kestabilan rilis aplikasi di tangan pengguna transaksi riil terlacak secara otomatis tanpa mengandalkan laporan bug manual dari pengguna.
* **Decision:** Mengintegrasikan **Sentry SDK** untuk pelaporan galat penulisan kode (*error logging telemetry*) di layer kode Flutter/Dart, dan **Firebase Crashlytics** untuk menangani pelaporan aplikasi mati mendadak (*native crash reporting*) pada sistem operasi Android/iOS.
* **Consequences:** Seluruh error pattern dari skema Result Pattern di domain layer wajib dikirimkan payload log-nya secara senyap ke Sentry jika status error berkategori *Critical Severity Fault*.

### FIN-ADR-016: Konsolidasi Notifikasi Tunggal Anti-Fatigue Pengguna
* **Status:** `ACCEPTED`
* **Context:** Aplikasi finansial yang memicu notifikasi terpisah untuk tagihan, utang, piutang, dan pencapaian target tabungan secara acak akan membuat pengguna tidak nyaman (*notification fatigue*).
* **Decision:** Seluruh modul pengingat wajib menyalurkan payload push-notification mereka melalui **Satu Kanal Notifikasi Terkonsolidasi (Unified Notification Channel)** dengan tanda bunyi audio berseragam yang dikunci pada file proyek: `reminder.mp3`.
* **Consequences:** AI Agents dilarang membuat kanal notifikasi lokal baru secara modular di dalam fitur masing-masing. Registrasi kanal dikunci murni pada level konfigurasi global aplikasi.

### FIN-ADR-017: Isolasi Variabel Runtime Lingkungan Kerja Backend
* **Status:** `ACCEPTED`
* **Context:** Mencegah terjadinya kebocoran data pengujian atau manipulasi saldo testing developer masuk ke dalam database transaksi produksi asli pengguna.
* **Decision:** Pemisahan endpoint jaringan dan kunci enkripsi Supabase wajib diisolasi penuh menggunakan dua berkas konfigurasi variabel lingkungan terpisah, yakni `.env.development` untuk pengujian lokal developer, dan `.env.production` untuk kompilasi rilis pasar.
* **Consequences:** File `.env.production` dilarang dimasukkan ke dalam pelacakan repositori Git publik (*Git Ignore Compliance Rule*).

### FIN-ADR-018: Standar Pengalaman Pengguna Tanpa Sinyal (Offline UX Standard)
* **Status:** `ACCEPTED`
* **Context:** Sejalan dengan keputusan ekosistem *Online Only* (**FIN-ADR-002**), aplikasi rentan mengalami pembekuan layar jika internet mati di tengah proses transaksi.
* **Decision:** Aplikasi **DILARANG CRASH** atau menampilkan layar kosong putih. Lapisan presentasi data numerik keuangan wajib memicu penutupan angka transaksi dengan komponen **Skeleton Shimmer Loading** abu-abu tipis, serta memunculkan **Persistent Offline Banner** berwarna Merah/Hitam yang melayang statis di sisi bawah layar tepat di bawah bar navigasi.
* **Consequences:** Fungsi tombol aksi pengiriman form input otomatis diubah statusnya menjadi `Disabled` (tidak dapat ditekan) selama status koneksi dari package `connectivity_plus` mendeteksi hilangnya jaringan internet.

### FIN-ADR-019: Kebijakan Refaktor Ketat Fase Architecture Freeze
* **Status:** `ACCEPTED`
* **Context:** Menghilangkan penumpukan hutang teknis (*technical debt*) dari hasil pengerjaan visual frontend slicing Fase 2 sebelum melangkah ke integrasi backend.
* **Decision:** Siklus *Sprint Refactor* saat ini berstatus **Architecture Freeze**. Pengerjaan refactor hanya diizinkan apabila memenuhi minimal salah satu kriteria gerbang:
    1. Mengurangi Technical Debt (Warna hardcode, tulisan string manual).
    2. Komponen visual digunakan oleh minimal dua modul terpisah sehingga wajib dilebur menjadi *Shared Component*.
    3. Meningkatkan kemudahan pemeliharaan (*Maintainability*) tanpa mengubah perilaku visual aplikasi di mata pengguna.
* **Consequences:** AI Agents **DILARANG KERAS** menambah fitur baru, mendesain ulang tata letak yang mengubah estetika layout, atau mengubah alur rute navigasi selama refactor berjalan.

### FIN-ADR-020: Batas Kualitas Keluar Tugas (Definition of Done Gate)
* **Status:** `ACCEPTED`
* **Context:** Menjamin standarisasi kualitas penulisan kode program dari seluruh developer manusia maupun robot asisten AI sebelum kode di-merge ke branch utama repositori.
* **Decision:** Sebuah modul atau file screen dinyatakan tuntas (*Done*) apabila berhasil memenuhi seluruh kriteria wajib berikut:
    * ✅ Visual UI responsif di berbagai skala resolusi layar emulator.
    * ✅ Lolos pengujian terminal `dart format .` dengan struktur rapi.
    * ✅ Lolos pemindaian statis `flutter analyze` dengan status **Zero Issues & Zero Warnings**.
    * ✅ Bersih total dari variabel warna hardcode (Wajib menggunakan token `AppColors`).
    * ✅ Isolat data dummy keluar dari fungsi `build()`.
    * ✅ Lulus uji verifikasi mandiri (*Self Testing UX Framework*).
* **Consequences:** Kegagalan memenuhi satu poin checklist di atas otomatis membatalkan status kelayakan tugas dan kode akan ditolak oleh sistem peninjau arsitektur (*Architecture Quality Gate*).

### FIN-ADR-021: Standardisasi Tata Letak Header Navigasi
* **Status:** `ACCEPTED`
* **Context:** Penggunaan satu pola `Row` untuk screen utama dan screen turunan menyebabkan tombol kembali hilang, judul bergeser dari pusat viewport, serta ukuran header berbeda antar-module.
* **Decision:** Header utama dengan judul rata kiri dan tanpa tombol kembali hanya berlaku ketika screen sedang dirender di dalam shell bottom navigation aktif. Screen yang dibuka sebagai route standalone, melalui Quick Action, atau sebagai screen turunan wajib memakai header detail dengan tombol kembali di kiri, judul `20px` tepat di tengah viewport, serta action opsional di kanan. Implementasi wajib melalui constructor shared `AppMainPageHeader` dan `AppMainPageHeader.detail`.
* **Consequences:** Header hardcode pada feature dilarang. `Transaksi`, `Laporan`, dan `Dompet` wajib menerima konteks shell: tampil sebagai header utama di bottom nav, tetapi berubah menjadi header detail saat dibuka dari Quick Action. Slot kiri dan kanan header detail harus simetris agar action tidak menggeser judul. Tagihan selalu memakai layout detail karena tidak berada di bottom navigation.

---

## BAB 4: Resolusi Konflik Hukum Arsitektur

Dokumen `01_DECISION_REGISTRY.md` ini memegang kendali kepemimpinan tertinggi di dalam folder `docs/`. Apabila Claude Code atau Codex menemukan instruksi pada berkas operasional lama (seperti klausul prosedur di dalam file `SOP.md` atau urutan pengerjaan di `WORKFLOW.md` versi terdahulu) yang bertentangan dengan isi kamus **21 Keputusan FIN-ADR** di atas, maka aturan lama tersebut **demi hukum dinyatakan gugur, usang, dan batal secara otomatis**. Agen AI wajib tunduk mutlak pada kompas keputusan yang tercatat di dalam berkas registri ini.
