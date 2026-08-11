# 02_REQUIREMENT_REGISTRY

**Version:** 2.0.0 (Reconstructed & Machine-Readable)  
**Status:** LOCKED & ACTIVE  
**Target Readers:** Autonomous AI Development Agents (Codex, Claude Code, Gemini VS Code Workspace)  
**Single Source of Truth (SSOT):** Registri Spesifikasi Kebutuhan Fitur Aplikasi Finansia

---

## BAB 1: Metadata & Dokumen Kontrol

### 1.1 Ruang Lingkup Dokumen
Dokumen ini bertindak sebagai satu-satunya pusat data rujukan untuk seluruh spesifikasi fungsional fitur, kebutuhan modul antarmuka (*screen requirements*), serta pengelompokan tingkat kompleksitas pengembangan dalam proyek Finansia. Dokumen ini memisahkan murni *apa saja kebutuhan fitur yang harus dibangun* tanpa mencampurkan alasan arsitektur atau filosofi tingkat tinggi.

### 1.2 Standar Kepatuhan Agen AI
Codex dan Claude Code **WAJIB** merujuk pada kode ID Fitur (`REQ-MOD-XXX`) ketika memproduksi komponen UI baru. Agen AI **DILARANG** menambahkan elemen masukan data (*input field*), membuang visualisasi informasi finansial, atau mengubah aturan klasifikasi modul tanpa adanya pembaruan tertulis di dalam dokumen registri kebutuhan ini.

---

## BAB 2: Matriks Klasifikasi Modul & Kesiapan Implementasi

Untuk mempermudah manajemen pengerjaan tugas oleh Agen AI, seluruh sub-modul layar Finansia diklasifikasikan secara tegas ke dalam dua kategori utama:
* **Kategori A (UI Stabil):** Lapisan antarmuka yang strukturnya statis dari pengerjaan Fase 2 dan dijamin tidak mengalami pergeseran atau pembongkaran tata letak visual saat lapisan integrasi *database backend* (Supabase) dimasukkan.
* **Kategori B (Semi-Dinamis):** Lapisan antarmuka yang memiliki form masukan kompleks, memicu validasi data bersyarat secara *on-the-fly*, serta membutuhkan perhitungan algoritma domain finansial secara real-time.

| ID Fitur | Nama Sub-Modul Layar | Klasifikasi Kompleksitas | Status Frontend Slicing | Status Integrasi Core Engine |
| :--- | :--- | :--- | :--- | :--- |
| **REQ-MOD-001** | List Dompet (Wallet List) | Kategori A (UI Stabil) | ✅ 100% Selesai | ⏳ Pending Refactor |
| **REQ-MOD-002** | Detail Dompet (Wallet Detail) | Kategori A (UI Stabil) | ✅ 100% Selesai | ⏳ Pending Refactor |
| **REQ-MOD-003** | Tambah/Edit Dompet | Kategori A (UI Stabil) | ✅ 100% Selesai | ⏳ Pending Refactor |
| **REQ-MOD-004** | Edit Profil Pengguna | Kategori A (UI Stabil) | ✅ 100% Selesai | ⏳ Pending Refactor |
| **REQ-MOD-005** | Pengaturan Keamanan (PIN & Biometric) | Kategori A (UI Stabil) | ✅ 100% Selesai | ⏳ Pending Refactor |
| **REQ-MOD-006** | Pengaturan Tema & ARB Localization | Kategori A (UI Stabil) | ✅ 100% Selesai | ⏳ Pending Refactor |
| **REQ-MOD-007** | Form Transaksi Cerdas 3-in-1 | Kategori B (Semi-Dinamis) | ✅ 100% Selesai | ⏳ Pending Refactor |
| **REQ-MOD-008** | Manajemen Tagihan (Bills Management) | Kategori B (Semi-Dinamis) | ✅ UI & Visual QA Selesai | 🟡 Mock Repository; Backend Pending |
| **REQ-MOD-009** | Manajemen Utang-Piutang (Debt Module) | Kategori B (Semi-Dinamis) | ✅ 100% Selesai | ⏳ Pending Refactor |
| **REQ-MOD-010** | Kalkulator Cicilan Otomatis (Tenure Engine)| Kategori B (Semi-Dinamis) | ❌ Belum Slicing | ❌ Belum Ada |
| **REQ-MOD-011** | Target Perencanaan Tabungan (Financial Goals) | Kategori B (Semi-Dinamis) | ✅ 100% Selesai | ⏳ Pending Refactor |
| **REQ-MOD-012** | Analisis Laporan Keuangan (Narrative Report UI) | Kategori B (Semi-Dinamis) | ✅ UI & Preview Selesai | 🟡 Mock Repository; Export Backend Pending |
| **REQ-MOD-013** | Riwayat & Detail Transaksi | Kategori A (UI Stabil) | ✅ UI Selesai | 🟡 Mock Repository; Backend Pending |

---

## BAB 3: Spesifikasi Detil Kebutuhan Fungsional per Sub-Modul

### REQ-MOD-001: List Dompet (Wallet List Screen)
* **Kebutuhan Visual:** Layar **WAJIB** menampilkan ringkasan seluruh aset finansial pengguna dalam bentuk daftar kartu modular. Kategori *Cash* (Uang Tunai) **WAJIB** ditampilkan setara derajatnya dengan Rekening Bank, E-Wallet, dan Kartu Kredit. Warna kartu Bank/E-Wallet mengikuti warna utama institusi yang dipilih, sedangkan logo wajib mempertahankan warna asli aset tanpa `ColorFilter`.
* **Fungsionalitas Kunci:** * Menyediakan fungsi pencarian (*Search*) nama dompet secara instan.
    * Menyediakan komponen penyaringan (*Filter*) berdasarkan jenis tipe aset dompet.
    * Menampilkan total akumulasi sisa saldo bersih (*Total Combined Balance*) dari seluruh dompet aktif di bagian paling atas halaman.

### REQ-MOD-002: Detail Dompet (Wallet Detail Screen)
* **Kebutuhan Visual:** Menampilkan informasi nama dompet, nomor rekening dompet, saldo spesifik dompet, logo Bank/E-Wallet tanpa label institusi, serta riwayat mutasi transaksi khusus yang mengalir keluar-masuk dari dompet tersebut. Form tambah/edit wajib meminta nomor rekening untuk Bank, E-Wallet, dan Kartu Kredit; field disembunyikan untuk Cash. Halaman edit menyediakan aksi hapus destruktif dengan dialog konfirmasi sebelum dompet dihapus dari daftar.
* **Fungsionalitas Kunci:** Riwayat transaksi **WAJIB** mendukung fungsi *Infinite Scroll (Lazy Loading)* bersambung per 20 data mutasi untuk mencegah kebocoran konsumsi memori gawai pengguna.

### REQ-MOD-003: Tambah/Edit Dompet (Wallet Form Screen)
* **Kebutuhan Visual:** Form input berstruktur bersih untuk mengonfigurasi dompet baru.
* **Masukan Data Wajib (Input Fields):**
    1.  Nama Dompet (Teks, Maksimal 30 Karakter).
    2.  Jenis Aset (Pilihan Terikat/Enum: Cash, Bank, E-Wallet, Credit Card).
    3.  Nama Bank/E-Wallet (Dropdown terikat aset logo; wajib untuk Bank, E-Wallet, dan Credit Card; disembunyikan untuk Cash).
    4.  Nomor Rekening/Akun (Angka; wajib selain Cash dan disembunyikan untuk Cash).
    5.  Saldo Awal (Angka Bulat Positif, Otomatis Memanggil Utilitas `CurrencyFormatter.rupiah()`).
    6.  Catatan Tambahan (Teks, Opsional, Maksimal 100 Karakter).

### REQ-MOD-004: Edit Profil Pengguna (Profile Screen)
* **Kebutuhan Visual:** Menampilkan kartu ringkasan identitas pengguna, status keanggotaan langganan (Free, Lite, Pro Premium), sisa kuota Kredit AI mingguan, dan daftar opsi konfigurasi gawai.
* **Fungsionalitas Kunci:** * **WAJIB** memanggil komponen `AppAvatar` untuk merender foto profil pengguna.
    * **DILARANG** menampilkan tombol atau menu "Backup & Restore Data Manual Ke Cloud", karena ekosistem Finansia murni berjalan secara real-time online terpusat di Supabase.

### REQ-MOD-005: Pengaturan Keamanan (Security Configuration Screen)
* **Fungsionalitas Kunci:** * **Setup PIN:** Sistem wajib menyediakan antarmuka input 6 digit angka untuk mengunci akses aplikasi. Validasi kecocokan PIN konfirmasi **WAJIB** diselesaikan sebelum menyimpan data ke penyimpanan aman.
    * **Biometric Guard Override:** Antarmuka tombol geser (*Switch Toggle*) untuk mengaktifkan pemindaian sidik jari (*Fingerprint*) atau wajah (*Face ID*) menggunakan integrasi modul lokal gawai.

### REQ-MOD-006: Pengaturan Tema & ARB Localization Screen
* **Fungsionalitas Kunci:** * Pilihan Tema Visual: Terdiri dari tiga status pilihan: *Light Mode, Dark Mode, dan Follow System Configuration*.
    * Lokalisasi Bahasa: Mengubah bahasa pengantar aplikasi secara deklaratif menggunakan rujukan file pelokalan `.arb` resmi (Bahasa Indonesia sebagai setelan standar aplikasi).

### REQ-MOD-007: Form Transaksi Cerdas 3-in-1 (Smart Form Automation)
* **Kebutuhan Antarmuka:** Satu form tunggal dinamis yang mampu berubah perilaku secara reaktif berdasarkan tipe transaksi yang dipilih oleh pengguna melalui mekanisme *Segmented Tab Control*.
* **Logika Kondisional Kolom Form:**
    * **Kondisi Pemasukan (Income):** Membuka kolom input: *Jumlah Uang, Tanggal, Dompet Tujuan, Kategori Pemasukan, Catatan*.
    * **Kondisi Pengeluaran (Expense):** Membuka kolom input: *Jumlah Uang, Tanggal, Dompet Sumber, Kategori Pengeluaran, Penerima (Opsional), Catatan*.
    * **Kondisi Transfer Aset:** Membuka kolom input: *Jumlah Uang, Tanggal, Dompet Sumber (Asal), Dompet Tujuan (Destinasi), Biaya Admin (Opsional, Angka Bulat), Catatan*.

### REQ-MOD-008: Manajemen Tagihan (Bills Management Engine)
* **Cakupan Layar:** Daftar tagihan, kalender tagihan, tambah tagihan, dan detail tagihan.
* **Fungsionalitas Kunci:**
    * Mencatat daftar pengeluaran rutin berulang pengguna (Sewa Kos, Netflix, Listrik, Internet).
    * Menampilkan status pelunasan bulan berjalan secara visual: Hijau untuk Lunas, Kuning untuk jatuh tempo dalam 3 hari kalender, Merah untuk Terlewat/Tunggakan, dan Netral untuk Terjadwal lebih dari 3 hari.
    * Status dihitung relatif terhadap awal hari lokal perangkat. Tagihan hanya berstatus Lunas jika memiliki waktu pelunasan pada siklus aktif.
    * Form Tambah Tagihan wajib memuat konfigurasi frekuensi siklus berulang (Enum: Mingguan, Bulanan, Tahunan).
    * Kalender menampilkan penanda pada tanggal yang memiliki tagihan dan daftar agenda untuk tanggal yang dipilih.
    * Aksi Tandai Lunas wajib meminta konfirmasi pengguna. Pada Fase 3A aksi memperbarui mock repository; pencatatan transaksi dan pemotongan saldo dompet menunggu integrasi Fase 3D.
* **Masukan Data Wajib (Input Fields):**
    1. Nama Tagihan (Teks, maksimal 40 karakter).
    2. Kategori (Enum: Hunian, Langganan, Utilitas, Pendidikan, Asuransi, Lainnya).
    3. Nominal (Angka bulat positif dengan `RupiahInputFormatter`).
    4. Tanggal Jatuh Tempo Berikutnya (Tanggal, tidak boleh sebelum hari ini).
    5. Frekuensi (Enum: Mingguan, Bulanan, Tahunan).
    6. Dompet Pembayaran (Pilihan nama dompet aktif).
    7. Pengingat (Boolean, aktif secara default).
    8. Catatan (Teks opsional, maksimal 100 karakter).
* **State Wajib:** Initial loading menggunakan skeleton, daftar kosong menggunakan empty state, kegagalan menyediakan aksi coba lagi, dan mutasi tambah/pelunasan tidak boleh menghilangkan daftar yang sudah tampil.

### REQ-MOD-009: Manajemen Utang-Piutang (Debt Module Screen)
* **Fungsionalitas Kunci:** * Memisahkan daftar pencatatan secara tegas antara Dana Masuk yang Wajib Dikembalikan (Utang) dan Dana Keluar yang Akan Diterima Kembali (Piutang).
    * Menyediakan fungsi pelunasan cicilan parsial (mencicil sebagian nilai utang) yang otomatis langsung memotong nilai saldo dompet sumber terpilih dan memperbarui sisa pokok utang secara realtime.

### REQ-MOD-010: Kalkulator Cicilan Otomatis (Tenure Advanced Financial Engine)
* **Logika Domain Keuangan Mutlak (Strict Mathematical Engine Specification):**
    Sub-modul ini mengelola simulasi kalkulasi pinjaman jangka panjang secara profesional dengan batasan durasi kaku berikut:
    * **Kategori Properti / KPR:** Batas durasi masa pinjaman (*Tenure*) ditentukan **Maksimal 20 Tahun**.
    * **Kategori Kendaraan Bermotor:** Batas durasi masa pinjaman (*Tenure*) ditentukan **Maksimal 5 Tahun**.
* **Kalkulasi Suku Bunga:** Algoritma kalkulator wajib mendukung perhitungan matematika finansial untuk dua jenis skema suku bunga:
    1.  **Suku Bunga Tetap (Flat Rate):** Cicilan bulanan dihitung konstan dari persentase total pokok pinjaman awal dibagi bulan tenor.
    2.  **Suku Bunga Mengambang (Floating Rate):** Nilai beban bunga cicilan disesuaikan secara dinamis mengikuti parameter indeks suku bunga pasar makro yang disinkronkan dari server.
* **Output Perhitungan:** Sistem wajib memaparkan rincian lembar tabel amortisasi (*Amortization Schedule*) yang memecah porsi pembayaran Nilai Pokok Pinjaman versus Porsi Nilai Beban Bunga dari bulan pertama hingga bulan termin terakhir habis.

### REQ-MOD-011: Target Perencanaan Tabungan (Financial Goals UI)
* **Kebutuhan Visual:** Menampilkan visualisasi persentase indikator kemajuan (*Progress Bar Indicator*) pencapaian tabungan (contoh: "Target Beli Laptop: Rp 5.000.000 / Rp 15.000.000 - Selesai 33%").
* **Fungsionalitas Kunci:** Menyediakan form alokasi khusus untuk memindahkan sekian rupiah dari saldo dompet aktif masuk ke dalam kantong pengunci target tabungan tanpa dihitung sebagai pengeluaran transaksi harian.

### REQ-MOD-012: Analisis Laporan Keuangan (Narrative Report UI)
* **Kebutuhan Visual:** Menampilkan hero selisih, ringkasan pemasukan/pengeluaran, tren keuangan dua seri, diagram lingkaran (*Pie Chart*) kategori pengeluaran, sumber pemasukan, preset periode, filter rentang tanggal, kontrol privasi nominal, serta aksi export tunggal untuk `.pdf` dan `.xls`.
* **Fungsionalitas Kunci:** Seluruh ringkasan dan grafik wajib mengikuti periode aktif. Diagram lingkaran wajib bersifat interaktif; mengetuk irisan kategori membuka riwayat transaksi pengeluaran yang sudah terfilter. Export preview `.pdf`/`.xls` dan rekomendasi deterministik dari *Narrative Engine* sudah tersedia; pembuatan berkas final menunggu integrasi backend export.
* **State Wajib:** Initial loading dan perubahan periode menggunakan skeleton, kegagalan menyediakan aksi coba lagi, dan laporan tanpa transaksi menampilkan empty state.

### REQ-MOD-013: Riwayat & Detail Transaksi
* **Kebutuhan Visual:** Riwayat transaksi menampilkan pencarian, filter tipe `Semua/Pengeluaran/Pemasukan/Transfer`, filter rentang tanggal, daftar transaksi berkelompok secara kronologis, serta status nominal berwarna hijau untuk pemasukan, merah untuk pengeluaran, dan biru untuk transfer.
* **Fungsionalitas Kunci:** Daftar wajib menggunakan lazy loading sebanyak 20 item per halaman. Perubahan pencarian atau filter memuat ulang halaman pertama. Mengetuk item membuka detail yang menampilkan nominal, tipe, kategori, tanggal, dompet sumber/tujuan, dan catatan.
* **State Wajib:** Initial loading menggunakan skeleton, halaman kosong menggunakan empty state, kegagalan menyediakan aksi coba lagi, dan pemuatan halaman berikutnya tidak boleh menghilangkan data yang sudah terlihat.

---

## BAB 4: Aturan Integrasi Kontrol Form Universal

Seluruh form masukan data yang diproduksi oleh Agen AI untuk sub-modul di atas **HARUS** menerapkan tiga hukum keamanan berikut:
1.  **Zero Empty Values Gate:** Tombol aksi eksekusi utama (Simpan/Kirim) wajib berada dalam kondisi dinonaktifkan (`disabled`) secara visual selama komponen kontrol form mendeteksi adanya kolom masukan wajib (*required field*) yang bernilai kosong atau belum dipilih oleh pengguna.
2.  **Anti-Negative Numerical Constraint:** Seluruh kolom input finansial yang melibatkan nominal angka uang **DILARANG** menerima input karakter minus (`-`), tanda baca khusus, atau bernilai kurang dari nol. Sistem wajib memotong atau menolak input tersebut secara otomatis pada level teks kontrol klien.
3.  **Unified Input Field Format:** Seluruh input form finansial wajib berseragam menggunakan text field Material 3 berlapis dekorasi penunjuk mata uang rupiah statis di sisi depan kolom (Prefix Teks: "Rp ").
