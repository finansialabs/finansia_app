# 06_SOP

**Version:** 2.0.0 (Reconstructed & Procedure-Focused)  
**Status:** LOCKED & ACTIVE  
**Target Readers:** Autonomous AI Development Agents (Codex, Claude Code, Gemini VS Code Workspace)  
**Single Source of Truth (SSOT):** Prosedur Operasional Standar Pengembangan Aplikasi Finansia

---

## BAB 1: Ketentuan Umum & Ruang Lingkup Operasional

### 1.1 Fokus Dokumen
Dokumen ini secara eksklusif hanya memuat prosedur operasional, standarisasi langkah eksekusi wajib, dan peraturan tata tertib kerja tim. Dokumen ini DILARANG memuat penjelasan arsitektur, filosofi produk, spesifikasi fitur, maupun justifikasi teknis (alasan mengapa aturan dibuat wajib merujuk ke berkas 01_DECISION_REGISTRY).

### 1.2 Kepatuhan Mutlak Agen AI
Seluruh Agen AI (Codex, Claude, Gemini) yang beroperasi di dalam workspace VS Code WAJIB mengikuti urutan prosedur ini langkah demi langkah tanpa melompati satu pun tahapan. Kegagalan mematuhi prosedur operasional berakibat pada penolakan hasil kerja otomatis oleh sistem peninjau.

---

## BAB 2: Prosedur Pra-Coding & Pengelolaan Aset Visual

Sebelum menulis baris kode pertama untuk modul, screen, atau widget baru, pengembang dan Agen AI wajib menyelesaikan tiga tahapan pra-coding berikut secara berurutan:

### 2.1 Tahap 1: Prosedur Verifikasi Struktur Folder (Folder Mapping Check)
* Pengembang wajib memaparkan dan memeriksa rancangan pohon direktori fitur yang akan dibuat.
* Struktur folder wajib mematuhi cetak biru pola Feature-First dan Clean Architecture (Presentation, Domain, Data) yang diatur dalam berkas 04_ARCHITECTURE.
* Pembuatan komponen dilarang dimulai jika penempatan struktur direktori belum divalidasi sesuai standar.

### 2.2 Tahap 2: Prosedur Verifikasi & Validasi Aset
Setiap kebutuhan aset visual (ikon, ilustrasi, animasi) wajib divalidasi keamanannya sebelum didaftarkan ke dalam proyek:
* Pemeriksaan Transparansi & Resolusi: Seluruh aset gambar berformat .png wajib diperiksa aspek transparansinya (alpha channel) dan disesuaikan ukurannya agar memenuhi batas memori perangkat (anti-bloatware).
* Pengecekan Naming Convention: Nama aset wajib diubah menjadi format snake_case sebelum dipindahkan ke folder assets/images/. Contoh: gambar 583171.png wajib diubah menjadi dashboard_bg.png, dan animasi 583118.gif wajib dinamakan ai_scan_anim.gif.
* Prosedur Penundaan Tugas: Jika aset wajib yang dibutuhkan oleh suatu modul layar belum tersedia di repositori atau belum diserahkan oleh Product Owner, pengerjaan antarmuka yang bergantung langsung pada aset tersebut WAJIB DITUNDA hingga aset resmi diserahkan.

### 2.3 Tahap 3: Prosedur Agile Interactive UI Review
Proyek Finansia menolak deskripsi teks spesifikasi layar yang kaku sebelum coding. Proses review antarmuka dieksekusi menggunakan prosedur lincah (Agile):
* Pengembang membuat draf visual awal komponen antarmuka murni menggunakan token Design System (AppColors dan Material 3 Icons Rounded).
* Hasil slicing visual awal diserahkan langsung kepada Product Owner untuk ditinjau secara interaktif di layar emulator.
* Segala instruksi perubahan (seperti penambahan kolom input, penggantian ikon, atau pergeseran nilai padding) yang disampaikan langsung oleh Product Owner saat modul dikerjakan wajib langsung dieksekusi, dan dokumen kebutuhan diintegrasikan kemudian.

---

## BAB 3: Prosedur Disiplin Terminal Kaku (Quality Gate Procedures)

Setiap file kode program (.dart) yang telah selesai ditulis atau dimodifikasi wajib melewati gerbang pemeriksaan otomatis di terminal lokal sebelum diperbolehkan masuk ke tahap kommit Git.

### 3.1 Langkah 1: Otomasi Standardisasi Format Kode
* Pengembang wajib menjalankan perintah standardisasi linter format pada direktori root proyek:
  
  dart format .

* Perintah ini akan merapikan runtunan jarak tab, spasi, dan penataan kurung kurawal secara otomatis sesuai konvensi bahasa Dart.

### 3.2 Langkah 2: Otomasi Pemeriksaan Statis Linter Kompilator
* Setelah proses pemformatan selesai, pengembang wajib menjalankan perintah analisis statis linter:
  
  flutter analyze

* Kriteria Kelulusan Mutlak: Hasil keluaran dari perintah analyze wajib berstatus bersih sempurna tanpa kesalahan, ditandai dengan pesan Zero Issues / Zero Warnings.
* Jika terminal mendeteksi keberadaan satu saja peringatan kecil (Warning atau Info), file tersebut DILARANG diajukan untuk proses merge dan status tugas otomatis dinyatakan tidak lulus gerbang kualitas (Quality Gate Rejection).

---

## BAB 4: Peraturan Validasi Komponen Bersama (Shared Components Regulation)

Mencegah penumpukan hutang teknis (technical debt) akibat developer menulis komponen antarmuka yang berulang-ulang (code redundancy).

### 4.1 Prosedur Pengecekan Reusability Kode
* Sebelum membuat widget UI lokal baru, Agen AI and pengembang wajib memindai direktori lib/design_system/components/ untuk memeriksa apakah komponen serupa sudah pernah dibangun sebelumnya.
* Jika komponen visual tersebut sudah ada (seperti PrimaryButton atau AppAvatar), pengembang WAJIB menggunakan komponen bersama tersebut dan dilarang keras menulis ulang implementasi layout baru dari nol.

### 4.2 Prosedur Eskalasi Modul Lokal Menjadi Shared Component
* Jika sebuah widget visual awalnya dibuat khusus di dalam folder internal fitur (widgets lokal), namun dalam perkembangannya digunakan oleh minimal dua modul fitur yang berbeda:
* Widget tersebut WAJIB dikeluarkan dari folder internal fitur, dibersihkan dari ketergantungan logika lokal, lalu dipindahkan ke dalam direktori komponen bersama global lib/design_system/components/.

---

## BAB 5: Batasan Perilaku Pemrograman Antarmuka UI (UI Code Constraints SOP)

Aturan operasional kaku saat menulis file presentation visual untuk mencegah anomali kebocoran state:

### 5.1 SOP Pengosongan Fungsi Presentasi UI
* Seluruh widget UI komponen anak (Child Widget) WAJIB didesain pasif dan bodoh menggunakan kelas StatelessWidget.
* DILARANG menulis kalkulasi matematika sisa saldo, persentase kemajuan progress anggaran, atau logika bisnis kondisional di dalam fungsi build komponen UI anak. Seluruh kalkulasi wajib diselesaikan di lapisan UseCase atau Controller dan disuntikkan bersih dalam bentuk string atau angka matang.

### 5.2 SOP Pembersihan Data Dummy
* Sebelum siklus tugas dinyatakan selesai, seluruh pengalokasian array data tiruan (dummy/mock data) yang digunakan untuk kebutuhan slicing visual WAJIB dibersihkan dan dikeluarkan dari fungsi build().
* Data tiruan untuk keperluan testing antarmuka harus diletakkan sebagai variabel statis konstan di luar kelas widget, atau dipisahkan ke dalam folder penampung khusus di direktori presentation/mock/.

---

## BAB 6: Status & Kebijakan Penguncian Dokumen (Lock Policy)

* Berkas 06_SOP.md ini berstatus LOCKED & ACTIVE.
* Perubahan fisik atau modifikasi poin prosedur di dalam berkas ini hanya diizinkan apabila terjadi perombakan besar pada teknologi inti (seperti migrasi framework), perubahan kesepakatan manajemen tim operasional, atau terdapat perintah tertulis yang disetujui bersama berdasarkan Architecture Decision Record (ADR). Perbaikan minor atau penyesuaian gaya penulisan individu dilarang mengubah standar operasional ini.
