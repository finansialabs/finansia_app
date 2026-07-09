# MASTER_DOCUMENT_v1.9.1

## Chapter 1 — Document Information
**1.1 Document Information**
* **Document Name:** MASTER_DOCUMENT
* **Project Name:** Finansia
* **Version:** 1.9.1
* **Status:** Under Development (Phase 1 - Just Started)
* **Document Type:** Software Requirements Specification (SRS) & Software Design Document (SDD)
* **Author:** Finansia AI (Lead Developer)
* **Product Owner:** Client
* **Target Platform:** Android
* **Distribution:** Google Play Store
* **Programming Language:** Dart
* **Framework:** Flutter Stable 3.44.3
* **Architecture:** Feature First + Clean Architecture
* **Last Updated:** Setelah setiap Phase/Modul selesai
* **Master Branch:** main

**1.2 Document Purpose**
Dokumen ini merupakan sumber dokumentasi utama (Single Source of Truth) untuk seluruh proses pengembangan aplikasi Finansia. Seluruh keputusan mengenai arsitektur, struktur folder, standar penulisan kode, fitur, aturan bisnis, integrasi backend, hingga proses rilis wajib mengacu pada dokumen ini.

**1.3 Intended Audience**
Dokumen ini ditujukan kepada: Product Owner, Developer, UI/UX Designer, QA Tester, Future Developer.

**1.4 Document Maintenance**
Dokumen hanya boleh diperbarui setelah: Satu Phase selesai, Terjadi perubahan Requirement, Disetujui oleh Client. Perubahan dicatat pada Change Log.

**1.5 Document Priority**
Apabila terjadi perbedaan antara implementasi aplikasi dengan dokumen ini, maka dokumen ini menjadi acuan utama.

**1.6 Project Identity**
Nama Aplikasi: Finansia | Tagline: Kelola Keuangan Lebih Cerdas.

**1.7 Supported Platform**
Didukung: Android. Tidak Didukung: iOS, Windows, macOS, Linux, Web.

**1.8 Release Target**
Distribusi aplikasi dilakukan melalui: Google Play Store. Distribusi di luar Play Store tidak menjadi bagian dari proyek ini.

**1.9 Development Method**
Metode pengembangan menggunakan pendekatan bertahap: Blueprint ↓ Design ↓ Frontend ↓ Backend ↓ Testing ↓ Release.

**1.10 Documentation Policy**
Seluruh perubahan proyek wajib diperbarui ke Master Document. Master Document merupakan dokumentasi resmi proyek.

---

## Chapter 2 — Executive Summary
**2.1 Project Overview**
Finansia adalah aplikasi manajemen keuangan pribadi berbasis Android yang dirancang untuk membantu pengguna mencatat, mengelola, menganalisis, dan merencanakan keuangan secara mudah, cepat, aman, dan realtime.

**2.2 Background**
Sebagian besar aplikasi pencatat keuangan masih memiliki beberapa kekurangan, seperti: Pencatatan manual yang memakan waktu, Tidak mendukung kolaborasi keluarga, Tidak memiliki bantuan AI, Sulit digunakan oleh pengguna baru, Terlalu kompleks untuk penggunaan sehari-hari. Finansia dikembangkan untuk mengatasi permasalahan tersebut.

**2.3 Main Features**
Authentication, Dashboard, Wallet, Transactions, Hybrid AI, Debt & Receivable, Planning, Analytics, Shared Wallet, Finansia Pro.

**2.4 Core Philosophy**
Finansia mengutamakan: Kemudahan penggunaan, Kecepatan, Keamanan, Konsistensi, Realtime, Cloud First.

**2.5 AI Philosophy**
AI hanya digunakan untuk membantu pengguna menginput transaksi. AI tidak pernah mengambil keputusan finansial. Seluruh hasil AI wajib dikonfirmasi oleh pengguna.

**2.6 Cloud Philosophy**
Seluruh data utama disimpan pada Supabase. Perangkat hanya menyimpan data preference.

**2.7 Monetization Philosophy**
Monetisasi dilakukan tanpa mengganggu pengalaman pengguna. Pendapatan berasal dari: Google AdMob, Google Play Billing (Finansia Pro).

**2.8 Target User**
Target utama: Mahasiswa, Karyawan, Freelancer, UMKM, Pasangan, Keluarga.

**2.9 Project Lifetime**
Finansia dirancang sebagai aplikasi yang terus berkembang melalui pembaruan versi.

**2.10 Executive Conclusion**
Finansia bukan hanya aplikasi pencatat keuangan, tetapi merupakan platform pengelolaan keuangan pribadi yang modern dengan pendekatan Cloud First dan Hybrid AI.

---

## Chapter 3 — Project Vision
**3.1 Vision** Menjadi aplikasi manajemen keuangan pribadi terbaik di Indonesia yang modern, ringan, aman, realtime, dan mudah digunakan. Desain UX mengedepankan "Overlapping Floating Card".

**3.2 Mission** Membantu pengguna mengelola keuangan. Mengurangi waktu pencatatan transaksi. Menyediakan analisis keuangan yang mudah dipahami. Memberikan pengalaman penggunaan yang sederhana. Menjaga keamanan data pengguna.

**3.3 Core Values** Simplicity, Performance, Security, Reliability, Scalability, Maintainability.

**3.4 Long-Term Vision** Finansia dikembangkan sebagai platform yang dapat terus berkembang tanpa mengubah fondasi arsitektur.

**3.5 User Experience Vision** Pengguna harus dapat menggunakan aplikasi tanpa memerlukan panduan khusus.

**3.6 Technical Vision** Arsitektur harus tetap mudah dipelihara meskipun jumlah fitur terus bertambah.

**3.7 Business Vision** Membangun model bisnis Freemium yang memberikan manfaat bagi pengguna tanpa mengurangi kenyamanan penggunaan.

**3.8 AI Vision** AI menjadi asisten pencatatan transaksi, bukan pengganti pengguna.

**3.9 Cloud Vision** Seluruh sinkronisasi dilakukan otomatis tanpa memerlukan tindakan dari pengguna.

**3.10 Vision Statement** Finansia dikembangkan untuk menjadi aplikasi keuangan yang cepat, sederhana, aman, dan dapat digunakan oleh siapa saja.

---

## Chapter 4 — Project Goals
**4.1 Primary Goals** Membangun aplikasi keuangan modern. Memberikan pengalaman pengguna yang sederhana. Memastikan seluruh data tersimpan dengan aman. Mengurangi waktu input transaksi. Mendukung pengelolaan keuangan pribadi dan keluarga.

**4.2 Technical Goals** Clean Architecture, Feature First, Modular, Mudah dikembangkan, Mudah diuji.

**4.3 Performance Goals** Startup cepat, Navigasi responsif, Animasi halus, Konsumsi memori rendah.

**4.4 Security Goals** Authentication aman, PIN, Biometric, JWT, Row Level Security.

**4.5 Business Goals** Publish di Google Play Store, Menyediakan versi Gratis dan Pro, Model bisnis berkelanjutan.

**4.6 AI Goals** Mengurangi input manual, Meminimalkan kesalahan pencatatan, Menghemat penggunaan token OpenAI.

**4.7 User Goals** Pengguna dapat: Mengetahui kondisi keuangan, Mengelola utang, Mengelola piutang, Membuat target tabungan, Mengontrol pengeluaran.

**4.8 Development Goals** Setiap Phase harus menghasilkan fitur yang dapat diuji sebelum melanjutkan ke Phase berikutnya.

**4.9 Documentation Goals** Seluruh keputusan proyek wajib terdokumentasi.

**4.10 Success Criteria** Proyek dianggap berhasil apabila: Seluruh Phase selesai, Aplikasi stabil, Tidak terdapat bug kritis, Berhasil dipublikasikan di Google Play Store, Master Document selalu diperbarui sesuai perkembangan proyek.

---

## Chapter 5 — Project Scope
**5.1 Project Scope:** Finansia dikembangkan sebagai aplikasi manajemen keuangan pribadi berbasis Android yang berfokus pada pencatatan, pengelolaan, analisis, dan perencanaan keuangan dengan dukungan Cloud dan Hybrid AI. Aplikasi tidak dikembangkan sebagai aplikasi perbankan ataupun sistem akuntansi perusahaan.
**5.2 In Scope:** Autentikasi biometrik, Dashboard Premium (Overlapping Card), Manajemen Wallet (Cash, Bank, E-Wallet, Shared Wallet), Transaksi Ledger (3-in-1 form), Hybrid AI (OCR & Voice), Utang & Cicilan KPR, Perencanaan (Budget & Tabungan), Ekspor Data (PDF/Excel), Multi-Bahasa.
**5.3 Out of Scope:** Mobile Banking, Payment Gateway, Accounting ERP, Payroll, POS System. Manual Cloud Backup ditiadakan.
**5.4 Future Scope:** Widget, Wear OS, OCR Multi Receipt, dan Portofolio Investasi (Emas, Saham, Kripto) dialokasikan khusus untuk update Finansia Pro di masa depan.
**5.5 Scope Boundary:** Finansia hanya bertanggung jawab terhadap data yang dicatat oleh pengguna. Keputusan finansial tetap berada pada pengguna.
**5.6 Third Party Service:** Supabase, OpenAI, Google ML Kit, Google AdMob, Google Play Billing, Firebase Cloud Messaging.
**5.7 Data Ownership:** Seluruh data transaksi merupakan milik pengguna.
**5.8 AI Boundary:** AI hanya membantu membaca struk dan mengubah suara menjadi transaksi. AI tidak mengubah saldo otomatis.
**5.9 Cloud Boundary:** Cloud digunakan untuk: Authentication, Database, Storage, Realtime.
**5.10 Scope Lock:** Status 🔒 LOCKED.

---

## Chapter 6 — Project Constraints
**6.1 Platform Constraint:** Android Only.
**6.2 Distribution Constraint:** Google Play Store Only.
**6.3 Orientation Constraint:** Portrait Only.
**6.4 Internet Constraint:** Tanpa internet: Aplikasi hanya akan menampilkan *Skeleton Loading* pada halaman *Dashboard* (karena data utama tidak dapat dimuat dari Supabase) dan akan memunculkan notifikasi di bagian bawah layar (*Snackbar*) dengan pesan **"No internet connection"**. Seluruh proses baca/tulis data utama diblokir total tanpa adanya antrean transaksi lokal (*offline queue*).
**6.5 Backend Constraint:** Backend utama: Supabase.
**6.6 Database Constraint:** Database utama: PostgreSQL (Supabase).
**6.7 AI Constraint:** AI hanya digunakan pada: OCR, Voice.
**6.8 Storage Constraint:** Local Storage hanya digunakan untuk preference UI dan session.
**6.9 Security Constraint:** Autentikasi wajib menggunakan: JWT, PIN, Biometric.
**6.10 Constraint Lock:** Status 🔒 LOCKED.

---

## Chapter 7 — Functional Requirements
**7.1 Authentication (Modul 1 & 2):**
* Onboarding Carousel edukatif (3 slide).
* Terdapat tombol ganti bahasa (Language Switcher) pada sudut kiri atas layar Onboarding, sejajar dengan tombol Skip.
* Login cepat dengan Email & Google via Supabase.
* Sistem keamanan ganda: PIN 6-digit dan integrasi sensor Biometrik (Fingerprint/Face Unlock) yang aktif otomatis saat aplikasi kembali dari background.

**7.2 Dashboard (Modul 3):**
* Header dengan avatar pengguna, notifikasi, dan saldo bersih (Aset - Utang).
* UI menggunakan konsep *"Overlapping Floating Card"*.
* **8 Aksi Cepat (Drag-and-Drop):** *Grid* menu yang bisa dikustomisasi urutannya oleh pengguna.
* **Grafik Insight:** *Curve Line Chart* interaktif untuk tren bulanan.
* *Auto-Carousel* 4 Banner edukasi/promosi & daftar 5 transaksi terbaru.

**7.3 Wallets & Assets (Modul 4 & 5):**
* Kelola dompet (Tunai, Bank, E-Wallet).
* **Shared Wallet (Pro):** Sinkronisasi *real-time* antar pengguna, menampilkan nama *user* yang melakukan transaksi spesifik.

**7.4 Transactions (Modul 4 & 5):**
* History dengan filter kategori, tanggal, dompet.
* **Form Input Manual (3-in-1):** Tab Pemasukan, Pengeluaran, Transfer digabung dalam satu *sheet* dengan kalkulator mini bawaan untuk mempercepat input.
* Dukungan lampiran foto struk dan catatan.

**7.5 Hybrid AI Engine (Modul 6):**
* **Smart Bottom Sheet:** Tombol pusat (FAB) melayang untuk opsi pemindaian.
* Pindai Struk OCR otomatis (ekstrak barang, harga, kategori).
* Input Suara (Dictation) untuk pencatatan instan.
* Monetisasi: Pengguna gratis memiliki batas kuota dan dapat memutar *Rewarded Ads* untuk ekstra kuota.

**7.6 Debts & Installments (Modul 7):**
* **7.6.1 Cicilan (Installment Tracker):**
  * *Properti:* Harga Aset, Tenor maksimal 5 tahun untuk Kendaraan dan 20 tahun untuk Rumah/Properti.
  * *Skema Bunga:* Pilihan jenis bunga Flat atau Floating (Bertambah).
  * *Auto-Calculation:* Sistem mengkalkulasi bunga dan total cicilan bulanan secara otomatis berdasarkan input user.
  * *Status Indicator:* Memiliki 4 state/indikator penanda: Belum Bayar, Sudah Bayar, Terlambat, Selesai.
* **7.6.2 Utang & Piutang:**
  * *Fleksibilitas:* Tenor maksimal 3 tahun.
  * *Input:* Tidak memerlukan nominal cicilan bulanan wajib (Input nominal total dan tanggal jatuh tempo fleksibel).

**7.7 Planning (Modul 8 & 9):**
* **Budgeting:** Pembatasan per kategori dengan indikator visual *Progress Bar* (Hijau-Kuning-Merah).
* **Financial Goals:** Target tabungan dengan mesin kalkulasi otomatis (nominal yang harus disisihkan per bulan untuk mencapai target tepat waktu).

**7.8 Profile, Analytics & Settings (Modul 8 & 9):**
* Analitik mendalam dengan *Pie/Donut Chart*.
* Pengaturan *Light/Dark Mode*, Multi-Mata Uang.
* **Fitur Multi-Bahasa (Language Switcher):** Pengguna dapat mengubah bahasa aplikasi dan disimpan di *Local Storage*.
* **Ekspor Data (Excel/CSV/PDF):** Tersedia untuk pengguna Gratis (wajib menonton iklan Interstitial per unduhan) dan pengguna Pro (*unlimited*, tanpa iklan).

---

## Chapter 8 — Non Functional Requirements
**8.1 Performance:** Startup maksimal: 3 detik.
**8.2 Responsiveness:** Animasi minimal: 60 FPS.
**8.3 Reliability:** Sinkronisasi harus berjalan otomatis.
**8.4 Availability:** Supabase menjadi sumber data utama.
**8.5 Maintainability:** Menggunakan Clean Architecture, Feature First, dan Riverpod Code Generation.
**8.6 Scalability:** Mudah ditambahkan Screen, Module, Feature.
**8.7 Security:** Menggunakan JWT, RLS, PIN, Biometric, Enkripsi `.env`, dan App Obfuscation.
**8.8 Readability:** Kode wajib lolos Dart Format, Flutter Analyze tanpa error, Null Safety.
**8.9 Accessibility:** Seluruh UI harus tetap nyaman digunakan pada ukuran font sistem Android yang lebih besar.
**8.10 Requirement Lock:** Status 🔒 LOCKED.

---

## Chapter 9 — Business Modules
Jumlah Business Module: 8 Modul
1. Authentication & Security
2. Dashboard
3. Wallet
4. Transactions
5. Hybrid AI
6. Debt, Receivable & Installment
7. Planning
8. Profile, Analytics & Settings
**Business Module Policy:** Business Module bersifat tetap. Perubahan Business Module memerlukan revisi Master Document. Status 🔒 LOCKED.

---

## Chapter 10 — Technical Modules
Technical Module merupakan pembagian implementasi kode di dalam Business Module. Jumlah Technical Module dapat bertambah sesuai kebutuhan.
* Authentication: Splash, Onboarding, Login, Register, Forgot Password, PIN, Biometric.
* Dashboard: Header, Net Worth, Banner, Quick Menu, Chart, Recent Transaction.
* Wallet: Cash, Bank, E-Wallet, Shared Wallet.
* Transactions: Income, Expense, Transfer, Category, History, Search, Filter, Attachment.
* Hybrid AI: OCR, Voice, AI Parser, Draft Review.
* Debt: Debt, Receivable, Installment, Reminder.
* Planning: Budget, Saving Goal, Progress, Reminder.
* Profile: Analytics, Export, Settings, Subscription, Notification, About.
**Technical Module Policy:** Business Module tidak berubah. Technical Module dapat berkembang tanpa mengubah Business Module. Status 🔒 LOCKED.

---

## Chapter 11 — Project Roadmap & Status
Silahkan cek pada file **ROADMAP.md** untuk penjelasan lebih detail

---

## Chapter 12 — Technology Stack
* **Frontend:** Flutter Stable 3.44.3, Dart 3, Material Design 3.
* **Architecture:** Clean Architecture, Feature First, Riverpod, GoRouter.
* **Backend:** Supabase (Auth, PostgreSQL, Realtime, Storage) dengan *App Flavors*.
* **Localization:** Flutter `intl` menggunakan file `.arb`.
* **AI:** Google ML Kit, Android Speech Recognition, OpenAI API.
* **Monetization & Notification:** Google AdMob, Google Play Billing, Firebase Cloud Messaging.
* **Analytics & Monitoring:** Firebase Crashlytics / Sentry.
* **Technology Lock:** Status 🔒 LOCKED.

---

## Chapter 13 — Dependency Lock
Mengunci versi spesifik untuk mencegah kerusakan build di masa depan. Dilarang mengubah tanpa persetujuan.
* **Core:** `flutter_riverpod: ^2.4.9`, `go_router: ^12.1.1`, `supabase_flutter: ^2.3.0`, `flutter_dotenv: ^5.1.0`
* **UI:** `flutter_svg: ^2.0.9`, `fl_chart: ^0.65.0`, `intl: ^0.18.1`, `flutter_localizations`
* **Local Storage:** `shared_preferences: ^2.2.2`, `flutter_secure_storage: ^9.0.0`
* **Camera & AI:** `camera: ^0.10.5`, `image_picker: ^1.0.4`, `google_mlkit_text_recognition: ^0.11.0`, `speech_to_text: ^6.5.1`
* **Firebase & Utils:** `firebase_core: ^2.24.2`, `firebase_messaging: ^14.7.9`, `firebase_crashlytics: ^3.4.9`, `connectivity_plus: ^5.0.2`, `permission_handler: ^11.2.0`
* **Monetization:** `google_mobile_ads: ^3.1.0`, `in_app_purchase: ^3.1.11`
* **Status:** 🔒 LOCKED.

---

## Chapter 14 — Folder Structure
Sesuai dengan prinsip Clean Architecture, Scalability, dan Feature First, struktur folder disusun agar mudah dikelola dan tidak memerlukan proses refactor besar saat mengintegrasikan backend.

finansia_app/
│
├── android/
├── assets/
│   ├── fonts/
│   ├── icons/
│   ├── images/
│   ├── lottie/
│   └── sounds/
├── docs/
│   ├── MASTER_DOCUMENT.md
│   ├── CHANGELOG.md
│   └── ROADMAP.md
├── lib/
│   ├── app/
│   ├── core/
│   │   ├── constants/
│   │   ├── enums/
│   │   ├── errors/
│   │   ├── exceptions/
│   │   ├── l10n/                 <-- (Tempat file terjemahan .arb disimpan)
│   │   └── utils/
│   ├── shared/
│   ├── features/
│   │   ├── auth/
│   │   ├── dashboard/
│   │   ├── wallet/
│   │   ├── transaction/
│   │   ├── ai/
│   │   ├── debt/
│   │   ├── planning/
│   │   └── profile/
│   └── main.dart
├── test/
├── .env.development              <-- (Kredensial Project Finansia Dev)
├── .env.production               <-- (Kredensial Project Finansia Prod)
├── pubspec.yaml
└── README.md

**Aturan Penempatan:**
 * app/: Eksklusif untuk konfigurasi aplikasi (Router, Theme, Provider Global).
 * core/: Berisi fondasi logika (Network, Error, Helper, Utilities, dan Localization).
 * shared/: Berisi UI komponen/widget yang dipakai berulang.
 * features/: Seluruh modul bisnis didaftarkan di sini.

---

## Chapter 15 — Feature, Assets, Environment & Localization Guideline
**15.1 Struktur Spesifik Setiap Feature:** Pola repositories/ dan providers/ diposisikan ke dalam folder masing-masing fitur (tidak ditaruh di root).
**15.2 Assets & Docs Policy:** Struktur assets dipertahankan sederhana. Documentation diletakkan pada folder docs/.
**15.3 Localization Policy (Format ARB):** Semua string hardcoded dipindahkan ke dalam file .arb (misal: app_id.arb dan app_en.arb) yang berada di dalam folder lib/core/l10n/. Format ini Type-Safe dan secara kuat mendukung logika plurals.

---

## Chapter 16 — Asset Policy
**16.1 Level 1 Material Design 3:** Menggunakan seluruh komponen bawaan Flutter apabila tersedia.
**16.2 Level 2 Flutter Widget:** Developer membuat widget sendiri apabila Material 3 belum memenuhi kebutuhan (Contoh: Skeleton Loading, Card, Badge, Empty Widget).
**16.3 Level 3 Client Asset:** Digunakan apabila asset merupakan identitas visual aplikasi.
**16.4 Client:** Menyediakan Logo, Banner, Avatar, Flag, Social Icon, Splash Background, Onboarding Illustration, Ilustrasi khusus.
**16.5 Developer:** Tidak Membuat Logo, Banner, Avatar, Branding, Maskot tanpa persetujuan Client.
**16.6 Asset Lock:** Status 🔒 LOCKED.

---

## Chapter 17 — Design System
**17.1 Primary Color:** Green #16A34A.
**17.2 Typography:** Poppins.
**17.3 Radius Component:** Button (16), Card (20), Bottom Sheet (28), Dialog (24), Text Field (16).
**17.4 Spacing:** Menggunakan skala 4, 8, 12, 16, 20, 24, 32, 40, 48.
**17.5 Elevation:** Menggunakan Material Design 3. Shadow seminimal mungkin.
**17.6 Icon Style:** Material Symbols. SVG digunakan hanya untuk Logo, Social, Flag.
**17.7 Theme:** Light, Dark.
**17.8 Design System Lock:** Status 🔒 LOCKED.

---

## Chapter 18 — UI Guideline
**18.1 UI Guideline:** Seluruh UI wajib mengikuti mockup yang telah disetujui.
**18.2 Design Principle:** Clean, Minimal, Modern, Rounded, Spacious.
**18.3 Animation:** Durasi standar 200–300 ms.
**18.4 Loading:** Menggunakan Skeleton. Tidak menggunakan loading spinner penuh kecuali proses yang memerlukan waktu lama.
**18.5 Empty State:** Setiap halaman kosong memiliki: Ilustrasi, Judul, Deskripsi, Tombol aksi.
**18.6 Error State:** Harus memiliki: Pesan Error, Tombol Retry.
**18.7 Responsive:** Seluruh halaman harus mendukung berbagai ukuran layar Android.
**18.8 UI Guideline Lock:** Status 🔒 LOCKED.

---

## Chapter 19 — Navigation Guideline
**19.1 Navigation:** Navigation menggunakan GoRouter.
**19.2 Bottom Navigation:** Terdiri dari 1. Dashboard, 2. Wallet, 3. AI (Center FAB), 4. Planning, 5. Profile.
**19.3 FAB:** FAB hanya digunakan untuk Hybrid AI.
**19.4 Back Navigation:** Mengikuti standar Android.
**19.5 Route Naming:** Menggunakan snake_case. Contoh: /dashboard, /login, /transaction_history.
**19.6 Navigation Lock:** Status 🔒 LOCKED.

---

## Chapter 20 — Screen Inventory
**20.1 Authentication:** Splash, Onboarding, Login, Register, Forgot Password, Lock Screen, PIN, Biometric.
**20.2 Dashboard:** Dashboard, Notification.
**20.3 Wallet:** Wallet List, Add Wallet, Edit Wallet.
**20.4 Transaction:** Income, Expense, Transfer, History, Detail.
**20.5 Hybrid AI:** OCR, Voice, AI Review.
**20.6 Debt:** Debt, Receivable, Installment.
**20.7 Planning:** Budget, Saving Goal.
**20.8 Profile:** Analytics, Settings, Export, Premium, About.
**20.9 Screen Lock:** Status 🔒 LOCKED.

---

## Chapter 21 — Authentication Specification
**21.1 Authentication Method:** Finansia menyediakan dua metode autentikasi: Email & Password, Google Sign In.
**21.2 Registration Flow:** Alur registrasi: Register ↓ Input Data ↓ Verifikasi Email ↓ Buat PIN ↓ Aktifkan Biometric (Opsional) ↓ Dashboard.
**21.3 Registration Field:** Field wajib: Nama Lengkap, Email, Password, Konfirmasi Password, Jenis Kelamin.
**21.4 Login Flow:** Login ↓ Verifikasi ↓ PIN ↓ Biometric (Jika Aktif) ↓ Dashboard.
**21.5 Google Login Flow:** Login Google ↓ Supabase Authentication ↓ User Baru? ↓ YES ↓ Lengkapi Profil ↓ Pilih Jenis Kelamin (Jika Belum Tersedia) ↓ Dashboard. NO ↓ Dashboard.
**21.6 PIN:** PIN terdiri dari 6 Digit. PIN wajib dibuat setelah registrasi berhasil.
**21.7 Biometric:** Mendukung: Fingerprint, Face Unlock (jika didukung perangkat). Biometric bersifat opsional. Wajib diaktifkan kembali dari *background*.
**21.8 Logout:** Logout akan: Menghapus Session, Menghapus Token Lokal, Tetap mempertahankan Theme, Tetap mempertahankan Bahasa.
**21.9 Session:** Session dikelola menggunakan Supabase Authentication.
**21.10 Authentication Lock:** Status 🔒 LOCKED.

---

## Chapter 22 — Avatar Policy
**22.1 Default Avatar:** Finansia menyediakan dua avatar bawaan: avatar_male.svg, avatar_female.svg.
**22.2 Manual Register:** Pengguna wajib memilih Laki-laki atau Perempuan.
**22.3 Google Login:** Prioritas avatar: 1. Foto Profil User ↓ 2. Foto Google ↓ 3. Avatar Default.
**22.4 Avatar Update:** Pengguna dapat mengganti foto profil kapan saja.
**22.5 Avatar Storage:** Foto profil disimpan pada Supabase Storage.
**22.6 Avatar Display:** Jika avatar_url kosong ↓ Gunakan Avatar Default.
**22.7 Gender:** Gender hanya digunakan untuk menentukan Avatar Default.
**22.8 Avatar Naming:** avatar_male.svg, avatar_female.svg.
**22.9 Business Rule:** Avatar bawaan tidak disimpan sebagai URL. Aplikasi menentukan avatar berdasarkan gender apabila avatar_url kosong.
**22.10 Avatar Lock:** Status 🔒 LOCKED.

---

## Chapter 23 — Hybrid AI Engine
**23.1 AI Scope:** AI hanya digunakan untuk OCR Receipt dan Voice Transaction.
**23.2 OCR Flow:** Camera ↓ Google ML Kit ↓ Flutter Processing ↓ OpenAI ↓ JSON ↓ Review User ↓ Save.
**23.3 Voice Flow:** Microphone ↓ Speech Recognition ↓ Flutter Processing ↓ OpenAI ↓ JSON ↓ Review User ↓ Save.
**23.4 AI Output:** AI menghasilkan Draft Transaksi. AI tidak menyimpan transaksi.
**23.5 User Confirmation:** Pengguna wajib Review, Edit, Simpan.
**23.6 AI Failure:** Jika AI gagal ↓ Pengguna tetap dapat menginput manual.
**23.7 AI Offline:** OCR lokal tetap dapat membaca teks. OpenAI tidak dijalankan tanpa internet.
**23.8 AI Limitation:** AI tidak menghapus transaksi, tidak mengubah saldo, dan tidak menentukan keputusan finansial.
**23.9 AI History:** Finansia tidak menyimpan riwayat prompt OpenAI.
**23.10 Hybrid AI Lock:** Status 🔒 LOCKED.

---

## Chapter 24 — OpenAI Policy
**24.1 AI Provider:** Provider: OpenAI.
**24.2 Input:** OpenAI hanya menerima OCR Text dan Voice Text.
**24.3 Not Sent:** OpenAI tidak menerima Image dan Audio.
**24.4 Cost Optimization:** Seluruh preprocessing dilakukan di Flutter. OpenAI hanya menerima teks yang telah dibersihkan.
**24.5 JSON Response:** OpenAI wajib menghasilkan JSON.
**24.6 Prompt:** Prompt disimpan di aplikasi.
**24.7 Temperature:** Menggunakan nilai rendah agar hasil konsisten.
**24.8 AI Responsibility:** OpenAI hanya membantu parsing.
**24.9 AI Privacy:** Data dikirim hanya ketika pengguna menggunakan fitur AI.
**24.10 OpenAI Lock:** Status 🔒 LOCKED.

---

## Chapter 25 — Cloud Architecture & Environments
**25.1 Cloud Provider:** Supabase.
**25.2 App Flavors & Environments:** Aplikasi dipecah menjadi dua environment (Finansia Dev dengan .env.development, dan Finansia Prod dengan .env.production) agar database pengujian tidak bercampur dengan produksi.
**25.3 Single Source of Truth:** Supabase menjadi sumber data utama.
**25.4 Synchronization:** Realtime. Otomatis.
**25.5 Backup:** Tidak ada backup manual pengguna.
**25.6 Restore:** Tidak ada restore manual pengguna.
**25.7 Sync Button:** Tidak ada.
**25.8 Offline:** Aplikasi murni beroperasi secara online. Saat perangkat dibuka dalam kondisi offline, UI menampilkan *Skeleton Loading* dan notifikasi *Snackbar* **"No internet connection"**.
**25.9 Cloud Policy:** Pengguna tidak perlu mengetahui proses sinkronisasi.
**25.10 Cloud Lock:** Status 🔒 LOCKED.

---

## Chapter 26 — Local Storage Policy
**26.1 Digunakan Untuk:** Theme, Language, Remember Login, Session, PIN Hash, Biometric, Notification Preference, Onboarding.
**26.2 Tidak Digunakan Untuk:** Transaction, Wallet, Budget, Planning, Debt, Receivable.
**26.3 Storage Type:** SharedPreferences, Flutter Secure Storage.
**26.4 Session:** Session mengikuti Supabase.
**26.5 Preference:** Preference dapat dibaca tanpa internet.
**26.6 Sensitive Data:** Token disimpan pada Flutter Secure Storage.
**26.7 Clear Data:** Logout hanya menghapus Session.
**26.8 Cache:** Tidak digunakan sebagai sumber data utama.
**26.9 Storage Policy:** Cloud selalu menjadi prioritas.
**26.10 Local Storage Lock:** Status 🔒 LOCKED.

---

## Chapter 27 — Shared Wallet Specification
**27.1 Shared Wallet:** Shared Wallet memungkinkan dua pengguna berbagi dompet yang sama.
**27.2 Synchronization:** Realtime menggunakan Supabase.
**27.3 Transaction:** Seluruh transaksi langsung terlihat oleh seluruh anggota Shared Wallet.
**27.4 Ownership:** Wallet memiliki satu Owner.
**27.5 Member:** Owner dapat mengundang Member.
**27.6 Permission:** Member hanya dapat melakukan aksi sesuai hak akses yang diberikan.
**27.7 Notification:** Perubahan Shared Wallet menggunakan notifikasi tanpa suara.
**27.8 Leave Wallet:** Member dapat keluar dari Shared Wallet.
**27.9 Delete Wallet:** Hanya Owner yang dapat menghapus Shared Wallet.
**27.10 Shared Wallet Lock:** Status 🔒 LOCKED.

---

## Chapter 28 — Database Specification
Arsitektur database dirancang khusus untuk PostgreSQL di Supabase dan mematuhi prinsip *Row Level Security* (RLS).
**1. Modul Autentikasi & Profil**
 * **Tabel: profiles**
   * id (UUID, PK, FK \rightarrow auth.users.id)
   * full_name (Varchar)
   * email (Varchar)
   * gender (Varchar)
   * avatar_url (Text, Nullable)
   * pin_hash (Varchar, Nullable)
   * created_at (Timestamp)
**2. Modul Dompet & Transaksi**
 * **Tabel: wallets**
   * id (UUID, PK)
   * user_id (UUID, FK \rightarrow profiles.id)
   * name (Varchar)
   * type (Enum: cash, bank, e-wallet)
   * balance (Decimal/Numeric)
   * is_shared (Boolean, Default: false)
 * **Tabel: wallet_members** *(Khusus Shared Wallet)*
   * id (UUID, PK)
   * wallet_id (UUID, FK \rightarrow wallets.id)
   * user_id (UUID, FK \rightarrow profiles.id)
   * role (Enum: owner, member)
 * **Tabel: categories**
   * id (UUID, PK)
   * user_id (UUID, FK \rightarrow profiles.id)
   * name (Varchar)
   * type (Enum: income, expense)
   * icon_name (Varchar)
   * color_hex (Varchar)
 * **Tabel: transactions**
   * id (UUID, PK)
   * user_id (UUID, FK \rightarrow profiles.id)
   * wallet_id (UUID, FK \rightarrow wallets.id)
   * category_id (UUID, FK \rightarrow categories.id, Nullable)
   * type (Enum: income, expense, transfer)
   * amount (Decimal/Numeric)
   * transaction_date (Timestamp)
   * note (Text, Nullable)
   * receipt_url (Text, Nullable)
   * reference_type (Enum: installment, debt, receivable, Nullable)
   * reference_id (UUID, Nullable)
**3. Modul Cicilan (KPR & Kendaraan)**
 * **Tabel: installments** *(Master Cicilan)*
   * id (UUID, PK)
   * user_id (UUID, FK \rightarrow profiles.id)
   * asset_name (Varchar)
   * asset_type (Enum: vehicle, property, other)
   * asset_price (Decimal/Numeric)
   * down_payment (Decimal/Numeric)
   * interest_rate (Decimal/Numeric)
   * interest_type (Enum: flat, floating)
   * tenor_months (Integer)
   * total_loan_amount (Decimal/Numeric)
   * monthly_payment_estimate (Decimal/Numeric)
   * created_at (Timestamp)
 * **Tabel: installment_details** *(Tagihan Bulanan)*
   * id (UUID, PK)
   * installment_id (UUID, FK \rightarrow installments.id)
   * month_sequence (Integer)
   * due_date (Date)
   * amount_due (Decimal/Numeric)
   * status (Enum: belum_bayar, sudah_bayar, terlambat, selesai)
   * paid_at (Timestamp, Nullable)
**4. Modul Utang & Piutang**
 * **Tabel: debts_receivables**
   * id (UUID, PK)
   * user_id (UUID, FK \rightarrow profiles.id)
   * type (Enum: debt, receivable)
   * contact_name (Varchar)
   * total_amount (Decimal/Numeric)
   * remaining_amount (Decimal/Numeric)
   * due_date (Date)
   * status (Enum: active, paid)
   * created_at (Timestamp)
**5. Modul Perencanaan**
 * **Tabel: saving_goals**
   * id (UUID, PK)
   * user_id (UUID, FK \rightarrow profiles.id)
   * goal_name (Varchar)
   * target_amount (Decimal/Numeric)
   * current_amount (Decimal/Numeric)
   * target_date (Date)
   * status (Enum: active, achieved)
 * **Tabel: budgets**
   * id (UUID, PK)
   * user_id (UUID, FK \rightarrow profiles.id)
   * category_id (UUID, FK \rightarrow categories.id)
   * month (Integer)
   * year (Integer)
   * limit_amount (Decimal/Numeric)
   * spent_amount (Decimal/Numeric)
**Catatan Teknis (Database Rules):**
 1. **Row Level Security (RLS):** Kebijakan RLS Supabase: (auth.uid() = user_id). Pengguna hanya bisa melakukan Select, Insert, Update, Delete pada baris data miliknya sendiri.
 2. **Relasi Transaksi:** Pembayaran cicilan akan secara otomatis membuat record baru di tabel transactions (sebagai pengeluaran).
 3. **Kalkulasi Database:** Perhitungan progres Budget dan sisa utang akan menggunakan Database Trigger PostgreSQL.

---

## Chapter 29 — Notification Strategy
**29.1 Unified Reminder:** Finansia hanya menggunakan **satu kanal notifikasi khusus (Unified Notification)** untuk seluruh pengingat finansial (Cicilan, Utang, Piutang, dan Goals/Tabungan). Hal ini diatur agar pengguna tidak merasa terganggu dengan spam notifikasi.
**29.2 Sound:** Menggunakan reminder.mp3 sebagai suara notifikasi khusus.
**29.3 Status:** Pengguna dapat mematikan/menyalakan seluruh *reminder* ini dari halaman pengaturan.
**29.4 Information:** Notifikasi informasi (seperti Login, Shared Wallet) menggunakan Silent Notification.
**29.5 Push Notification:** Menggunakan Firebase Cloud Messaging.

---

## Chapter 30 — Security Policy
**30.1 Authentication:** Email, Google.
**30.2 PIN:** 6 Digit.
**30.3 Biometric:** Fingerprint, Face Unlock.
**30.4 JWT:** Menggunakan JWT dari Supabase.
**30.5 Row Level Security:** Seluruh tabel menggunakan RLS.
**30.6 API Key:** Disimpan secara rahasia di dalam file .env.development dan .env.production.
**30.7 HTTPS:** Seluruh komunikasi menggunakan HTTPS.
**30.8 Storage:** User hanya dapat mengakses file miliknya sendiri.
**30.9 Sensitive Data:** Tidak ditampilkan pada log aplikasi.
**30.10 Security Lock:** Status 🔒 LOCKED.
**30.11 App Obfuscation:** Pada saat *build release* versi Pro/Freemium, wajib menggunakan flag --obfuscate --split-debug-info agar APK/AAB tidak mudah di-*reverse engineer* oleh pihak tidak bertanggung jawab.

---

## Chapter 31 — Ads Strategy
**31.1 Monetization Method:** Finansia menggunakan: Google AdMob, Google Play Billing.
**31.2 Ads Placement:** Penempatan iklan tidak boleh mengganggu aktivitas utama pengguna.
**31.3 Banner Ads:** Banner hanya ditampilkan pada halaman yang telah ditentukan sesuai desain aplikasi.
**31.4 Rewarded Ads:** Rewarded Ads digunakan sebagai alternatif untuk mengakses fitur AI terbatas pada versi gratis.
**31.5 Interstitial Ads:** Pengguna versi Gratis wajib menonton iklan saat mengekspor laporan keuangan ke PDF/Excel.
**31.6 App Open Ads:** Tidak digunakan.
**31.7 Native Ads:** Tidak digunakan.
**31.8 Ads Frequency:** Iklan tidak boleh mengganggu proses pencatatan transaksi.
**31.9 Premium:** Pengguna Finansia Pro tidak melihat iklan.
**31.10 Ads Lock:** Status 🔒 LOCKED.

---

## Chapter 32 — Google Play Billing
**32.1 Billing Provider:** Google Play Billing.
**32.2 Subscription:** Finansia Pro menggunakan sistem berlangganan.
**32.3 Free Version:** Fitur utama tetap tersedia.
**32.4 Pro Version:** Mendapatkan: Shared Wallet, OCR Unlimited, Voice Unlimited, Export PDF, Export Excel, Advanced Analytics, Bebas Iklan.
**32.5 Billing Validation:** Validasi subscription mengikuti Google Play Billing.
**32.6 Restore Purchase:** Mengikuti mekanisme Google Play Billing.
**32.7 Expired Subscription:** Akun kembali menggunakan fitur versi Gratis.
**32.8 Cancellation:** Mengikuti kebijakan Google Play.
**32.9 Billing Policy:** Tidak ada pembelian di luar Google Play.
**32.10 Billing Lock:** Status 🔒 LOCKED.

---

## Chapter 33 — Coding Standard
**33.1 Language:** Dart.
**33.2 Architecture:** Feature First, Clean Architecture.
**33.3 Formatting:** Menggunakan dart format.
**33.4 Static Analysis:** flutter analyze wajib tanpa error.
**33.5 Null Safety:** Wajib menggunakan Null Safety.
**33.6 Naming:** Menggunakan snake_case untuk file.
**33.7 Widget:** Menggunakan const apabila memungkinkan.
**33.8 Code Duplication:** Menghindari duplikasi kode.
**33.9 Documentation:** Kode penting wajib diberi dokumentasi seperlunya.
**33.10 Coding Lock:** Status 🔒 LOCKED.
**33.11 State Management:** Implementasi Riverpod wajib menggunakan Riverpod Code Generation (@riverpod) untuk memastikan konsistensi penulisan dan mencegah kode boilerplate yang berantakan.

---

## Chapter 34 — Naming Convention
**34.1 File:** snake_case.
**34.2 Class:** PascalCase.
**34.3 Variable:** camelCase.
**34.4 Function:** camelCase.
**34.5 Constant:** camelCase sesuai standar Dart.
**34.6 Folder:** snake_case.
**34.7 Asset:** snake_case.
**34.8 Route:** snake_case.
**34.9 Database:** snake_case.
**34.10 Naming Lock:** Status 🔒 LOCKED.

---

## Chapter 35 — Error Handling Standard
**35.1 Error Message:** Seluruh error harus menampilkan pesan yang mudah dipahami pengguna.
**35.2 Retry:** Proses yang gagal karena jaringan harus menyediakan tombol Retry apabila memungkinkan.
**35.3 Validation:** Validasi dilakukan sebelum data dikirim.
**35.4 Exception:** Exception ditangani pada layer yang sesuai.
**35.5 Crash:** Aplikasi tidak boleh berhenti secara tiba-tiba karena error yang dapat ditangani.
**35.6 Network Error:** Menampilkan informasi kegagalan koneksi.
**35.7 AI Error:** Pengguna dapat kembali menggunakan input manual.
**35.8 Authentication Error:** Menampilkan informasi sesuai hasil autentikasi.
**35.9 Unknown Error:** Menampilkan pesan umum tanpa membocorkan informasi teknis.
**35.10 Error Handling Lock:** Status 🔒 LOCKED.
**35.11 Network Validation:** Setiap aksi mutasi atau pembacaan data utama dari Supabase wajib mengecek koneksi internet terlebih dahulu. Jika offline, panggil Skeleton UI dan Snackbar **"No internet connection"**.

---

## Chapter 36 — Logging Standard
**36.1 Development:** Logging hanya digunakan untuk proses pengembangan.
**36.2 Production:** Logging sensitif dinonaktifkan.
**36.3 Sensitive Data:** Tidak mencatat: Password, Token, PIN, Informasi sensitif pengguna.
**36.4 Error Log:** Hanya mencatat informasi yang diperlukan untuk analisis.
**36.5 Debug Log:** Digunakan selama proses development.
**36.6 Release:** Debug log tidak digunakan pada versi rilis.
**36.7 Log Format:** Menggunakan format yang konsisten.
**36.8 Privacy:** Log tidak boleh berisi data pribadi pengguna.
**36.9 Log Policy:** Logging mengikuti kebutuhan pengembangan.
**36.10 Logging Lock:** Status 🔒 LOCKED.

---

## Chapter 37 — Git Workflow & CI/CD
**37.1 Repository:** Seluruh source code disimpan pada GitHub.
**37.2 Main Branch:** Branch utama: main.
**37.3 Commit:** Commit dilakukan secara bertahap sesuai perkembangan proyek.
**37.4 Push:** Perubahan harus di-push ke repository.
**37.5 Pull:** Laptop baru mengambil source code melalui Git.
**37.6 Version:** Menggunakan Semantic Versioning.
**37.7 Documentation:** Master Document ikut diperbarui setiap selesai satu phase.
**37.8 Review:** Perubahan direview sebelum melanjutkan ke phase berikutnya.
**37.9 Backup Repository:** Menggunakan GitHub sebagai repository utama.
**37.10 Git Workflow Lock:** Status 🔒 LOCKED.
**37.11 Continuous Integration / Deployment (CI/CD):** Tim wajib menggunakan platform otomasi seperti GitHub Actions atau Codemagic. Pipeline CI/CD dikonfigurasi untuk menjalankan flutter analyze, *testing*, dan membangun *build* .aab secara otomatis agar rilis lebih aman dan konsisten.

---

## Chapter 38 — SOP (Standar Operasional Prosedur)
Silahkan cek pada file **SOP.md** untuk penjelasan lebih detail

---

## Chapter 39 — WORKFLOW (Alur Kerja Eksekusi)
Silahkan cek pada file **WORKFLOW.md** untuk penjelasan lebih detail

---

## Chapter 40 — Definition of Done
Sebuah fitur dinyatakan selesai apabila memenuhi seluruh kriteria berikut:
**40.1 UI:** Sesuai desain UI/UX dan responsif pada berbagai ukuran layar Android.
**40.2 Code Quality:** Ketiadaan error pada flutter analyze dan format kode rapi (*clean code quality*).
**40.3 Functionality:** Seluruh fungsi berjalan lancar sesuai Requirement.
**40.4 Testing:** Fitur telah diuji.
**40.5 Review:** Lulus uji QA dan review oleh Klien.
**40.6 Bug Fix:** Seluruh bug utama telah diperbaiki / ditangani.
**40.7 Documentation:** Master Document diperbarui.
**40.8 Done Status:** Fitur dinyatakan selesai dan dapat dilanjutkan ke phase berikutnya. Status 🔒 LOCKED.

---

## Chapter 41 — Testing Strategy
Mendefinisikan tolok ukur objektif pengujian aplikasi:
**41.1 Unit Testing:** Developer wajib menulis Unit Test untuk menguji logika bisnis pada Domain Layer dan Data Layer.
**41.2 Widget Testing:** Disarankan untuk menguji komponen UI (khususnya Shared Widgets dan layar transaksional) agar antarmuka tidak *break* saat ada pembaruan.
**41.3 Test Coverage:** Minimal Test Coverage ditetapkan pada 70% untuk fitur krusial (Kalkulasi Saldo, Autentikasi, dan Transaksi).
**41.4 Testing Lock:** Status 🔒 LOCKED.
