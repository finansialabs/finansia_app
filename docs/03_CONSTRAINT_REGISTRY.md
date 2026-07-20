# 03_CONSTRAINT_REGISTRY

**Version:** 2.0.0 (Reconstructed & Machine-Readable)  
**Status:** LOCKED & ACTIVE  
**Target Readers:** Autonomous AI Development Agents (Codex, Claude Code, Gemini VS Code Workspace)  
**Single Source of Truth (SSOT):** Registri Batasan Teknis dan Non-Fungsional (Guardrails)

---

## BAB 1: Metadata & Filosofi Batasan

Dokumen ini mendefinisikan batasan absolut sistem (*System Constraints*). Batasan adalah aturan kaku yang **DILARANG DILANGGAR** dalam kondisi apa pun oleh Agen AI maupun pengembang manusia, kecuali terdapat hak veto tertulis dari Product Owner yang membatalkan batasan tersebut (tercatat di `01_DECISION_REGISTRY`). 

Jika sebuah instruksi implementasi berpotensi melanggar daftar di bawah ini, Agen AI **WAJIB** menghentikan eksekusi dan meminta konfirmasi.

---

## BAB 2: Batasan Infrastruktur & Ekosistem (Infrastructure Constraints)

### CONS-INF-001: Ekosistem Strictly Online
Aplikasi Finansia beroperasi secara murni sebagai aplikasi *Online-Only*. 
* **DILARANG** mengintegrasikan *database* transaksional lokal seperti SQLite, Isar, atau Hive untuk melakukan *caching* atau antrean mutasi transaksi yang kompleks.
* **WAJIB** menggunakan Supabase secara *Real-time* sebagai satu-satunya *Single Source of Truth* untuk data pengguna.

### CONS-INF-002: Larangan Fitur Backup Manual
* **DILARANG** membuat halaman, tombol, atau fungsi "Backup / Restore Data ke Cloud" di seluruh modul aplikasi. Data pengguna telah dikelola dan dicadangkan secara terpusat oleh ekosistem awan Finansia.

### CONS-INF-003: Pemisahan Lingkungan Kerja (Environment Separation)
* **WAJIB** membaca API Keys dan konfigurasi *endpoint* menggunakan isolasi variabel. Pengujian lokal murni menggunakan `.env.development`.
* **DILARANG** mencampur atau menggunakan data dari `.env.production` selama fase modifikasi kode (*slicing/refactoring*).

---

## BAB 3: Batasan Resiliensi Antarmuka (Offline UX Constraints)

### CONS-UX-001: Zero Crash Policy (Anti-Blank Screen)
Apabila koneksi internet terputus di tengah sesi aplikasi atau pemuatan data gagal karena *timeout*:
* Aplikasi **DILARANG CRASH**, memunculkan peringatan ralat bawaan (*Red Screen of Death*), atau menampilkan layar putih kosong (*Blank Screen*).

### CONS-UX-002: Standar Intervensi Visual Offline
Saat mode *offline* terdeteksi oleh utilitas jaringan:
* Lapisan antarmuka **WAJIB** memunculkan komponen **Skeleton/Shimmer Loading** berwarna abu-abu tipis untuk menutupi seluruh area angka dan data yang gagal dimuat.
* **WAJIB** memunculkan **Persistent Offline Banner** (Pita Peringatan Statis) berwarna Merah atau Hitam yang melayang di bagian bawah layar (tepat di atas/di bawah Bottom Navigation Bar) hingga koneksi kembali pulih.
* Seluruh tombol aksi pengiriman form (*Submit/Save*) **WAJIB** berubah status menjadi dinonaktifkan (`disabled`).

---

## BAB 4: Batasan State & Arsitektur Data (State Constraints)

### CONS-STATE-001: Parent Data Injection Framework
Komponen anak (*Child Widget*) pada lapisan presentasi (seperti `WalletCard`, `PromoCarousel`, `TransactionItem`) **DILARANG** melakukan manajemen statusnya sendiri (*Self-Managed*).
* **DILARANG** menginisialisasi pengontrol *timer*, animasi mandiri, atau memanggil penarikan data independen dari dalam kelas anak.
* **WAJIB** didesain sebagai komponen "bodoh" (`StatelessWidget`) yang pasif menerima suntikan objek entitas bersih dari komponen Induk Cerdas (*Smart Parent*).

### CONS-STATE-002: Isolasi Data Tiruan (No Mock Data in Build)
* **DILARANG** mendeklarasikan atau mengalokasikan array data tiruan (*dummy data*) maupun model *mock* di dalam fungsi `build()`.
* Alokasi memori $O(N)$ untuk pengumpulan data **WAJIB** ditarik ke lapisan teratas dan diselesaikan hanya satu kali pada metode inisialisasi awal (contoh: `initState` milik komponen Induk).

---

## BAB 5: Batasan Visual & Aset Antarmuka (Visual Constraints)

### CONS-VIS-001: Larangan Variabel Warna Hardcode
* Agen AI **DILARANG KERAS** menggunakan warna lokal statis atau literal warna bawaan dari kerangka kerja (contoh: `Colors.green`, `Color(0xFF0000)`, `Colors.white.withOpacity(0.5)`).
* Seluruh rona warna **WAJIB** dipetakan secara absolut dari token Design System yang terpusat (contoh: `AppColors.primary`, `AppColors.textSecondary`).

### CONS-VIS-002: Batasan Manipulasi Vektor Lottie
* Agen AI **DILARANG** mewarnai aset Lottie secara dinamis di level *runtime* (*on-the-fly rendering*) menggunakan properti `LottieDelegates`. Metode ini memicu anomali *rendering* pada Material 3.
* Modifikasi warna aset animasi (seperti `scan.json`) **WAJIB** dilakukan secara fisik pada teks *source code* berkas JSON-nya langsung (menggunakan skrip pengubah eksternal menjadi `[1, 1, 1, 1]`) sebelum dimasukkan ke `pubspec.yaml`.

### CONS-VIS-003: Batasan Cakupan Liquid Glass
* Desain efek kaca transparan (*Liquid Glass / Glassmorphism*) **HANYA DIIZINKAN** untuk komponen kartu saldo utama (Hero Card). 
* **DILARANG** menggunakan efek blur yang berat ini untuk item senarai (*List Item*) atau form masukan data karena akan merusak stabilitas *Frame Rate* (FPS) ketika pengguna melakukan *scrolling*.

---

## BAB 6: Batasan Fase Pembekuan Arsitektur (Active Phase Constraints)

Siklus kerja saat ini sedang berada pada **Sprint Refactor (Architecture Freeze)**. Seluruh Agen AI **WAJIB** tunduk pada batasan *Out-of-Scope* berikut:

### CONS-PHASE-001: Feature & Redesign Freeze
* **DILARANG** menambah logika fitur baru atau sub-modul yang belum ada.
* **DILARANG** merombak desain UI hingga mengubah struktur estetika tata letak (*layout*).
* **DILARANG** mengubah struktur hierarki sistem perutean navigasi.

### CONS-PHASE-002: Dependency Package Freeze
* **DILARANG** melakukan instalasi atau penambahan *package library* eksternal baru ke dalam konfigurasi `pubspec.yaml`.
* **Pengecualian Otoritas Mutlak:** Penambahan *package* hanya diizinkan secara eksklusif untuk **`lottie: ^3.1.2`** sesuai dengan mandat dari Product Owner.
