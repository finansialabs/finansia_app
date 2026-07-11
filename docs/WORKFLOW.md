# WORKFLOW — Alur Kerja Eksekusi & Kolaborasi v2.0.0

Dokumen ini merupakan panduan resmi alur kerja harian untuk seluruh pengembang (termasuk AI) dalam proyek Finansia. Alur kerja ini wajib dipatuhi secara linier tanpa melompati tahapan demi menjaga kestabilan kode sesuai **MASTER_DOCUMENT_v2.0.0** dan **SOP_v2.0.0**.

---

## 1. Alur Kerja Pengembangan Fitur & Slicing UI (Fase 3A)
Alur ini digunakan saat tim memproduksi layar baru atau melengkapi sub-modul pada Fase 3A (Kategori A dan Kategori B):

### Tahap 1: Requirement & Klasifikasi Dokumen
- Client memberikan target sub-modul yang akan dikerjakan (contoh: "Layar Form Tambah Utang Baru").
- Developer melakukan analisis kesesuaian target dengan **BAB 3 MASTER_DOCUMENT** untuk memastikan fiturnya masuk ke dalam **Kategori A (UI Stabil)** atau **Kategori B (Semi-Dinamis)**.

### Tahap 2: Folder Mapping & Arsitektur Gate
- Sebelum menulis kode, Developer wajib memaparkan rancangan struktur folder berbasis *Feature First* kepada Client.
- Contoh penyajian untuk fitur `debt`:
  ```text
  lib/features/debt/presentation/
  ├── pages/debt_list_page.dart
  ├── pages/add_debt_page.dart
  └── widgets/debt_summary_card.dart
  ```

### Tahap 3: Checklist & Verifikasi Aset
- Developer mendata aset khusus (seperti ikon atau ilustrasi unik) yang diperlukan oleh modul tersebut.
- Client mengirimkan aset, lalu Developer melakukan pengecekan nama file, transparansi, serta resolusi. Pengerjaan ditunda jika aset wajib belum siap.

### Tahap 4: Inisialisasi Kode & Slicing Awal
- Coding hanya dimulai setelah Client memberikan instruksi eksplisit: **"Mulai Coding"**.
- Developer memproduksi draf visual awal antarmuka (*UI Slicing*) menggunakan data statis/ *dummy* berdasarkan *Design System* Finansia (`AppColors` & Material 3 Icons Rounded).

### Tahap 5: Otomatisasi & Self-Testing Lokal
- Sebelum mengajukan hasil kerja, Developer wajib membersihkan kodenya secara mandiri di terminal lokal:
  ```bash
  dart format .
  flutter analyze
  ```
- Kode tidak boleh mengandung error, warning, maupun fungsi penampung kosong (*code placeholder*) yang tidak perlu.

### Tahap 6: Peer Review Multi-AI (Quality Control)
- Kode bentukan AI Generator (Gemini) diserahkan kepada AI Reviewer (ChatGPT) untuk diaudit berdasarkan 10 Aspek Penilaian Clean Architecture (Type Safety, Performa, DRY, DoD, dsb).
- Jika ada catatan perbaikan, AI Generator wajib langsung melakukan *refactor* di detik itu juga sebelum visualnya diserahkan ke Client.

### Tahap 7: Client Live Visual Review & Real-Time Adjustment
- Hasil draf UI yang sudah murni bersih ditampilkan kepada Client untuk diuji coba alurnya secara interaktif.
- Proses modifikasi visual mengikuti **Agile Interactive UI Review**:
  - Segala bentuk penambahan/pengurangan kolom input, penyesuaian teks placeholder, penukaran ikon, atau pergeseran *padding* diinstruksikan langsung oleh Client secara *live*.
  - Developer wajib mengeksekusi revisi kilat tersebut secara dinamis hingga visual antarmuka disetujui (**Approved**) oleh Client.

### Tahap 8: Git Archiving & Push
- Setelah UI dinyatakan selesai dan disetujui, Developer mengeksekusi rantai Git secara disiplin:
  ```bash
  git status
  git add .
  git commit -m "feat(debt): slice add debt form screen with real-time feedback"
  git push origin main
  ```

### Tahap 9: Sinkronisasi Dokumentasi
- Developer memperbarui status penuntasan centang checklist pada file `ROADMAP.md` dan mencatat ringkasan perubahan jika diperlukan sebelum membuka lembar kerja sub-modul baru.

---

## 2. Alur Kerja Khusus Sprint Refactor (Architecture Freeze)
Siklus khusus yang saat ini sedang kita jalankan untuk menyamakan pola pemrograman global pada kode Fase 2. Aturan operasionalnya sangat ketat:

1. **Batasan Ketat (Strict Boundaries):**
   ❌ Dilarang melakukan *redesign* tampilan UI.
   ❌ Dilarang menambah fungsionalitas fitur baru.
   ❌ Dilarang menambah rute navigasi baru.
2. **Fokus Utama Pembersihan:**
   - Menyuntikkan komponen `AppAvatar` ke seluruh area profil/header.
   - Memusatkan fungsi format Rupiah lokal ke utilitas `CurrencyFormatter.rupiah()`.
   - Mengganti visual warna *hardcode* (`Colors.green`, dsb) menjadi token `AppColors`.
   - Mengeluarkan baris alokasi object data dummy keluar dari fungsi `build()`.
3. **Syarat Keluar Gate (Gate Exit):**
   Sprint dinyatakan selesai apabila semua screen Fase 2 terbukti menggunakan pola komponen *shared* yang seragam dan lulus pemeriksaan `flutter analyze` dengan status *zero issue*.

---

## 3. Protokol Kolaborasi Ekosistem Multi-AI
Untuk menjaga ritme kerja tetap presisi dan menghindari distorsi memori chat AI, kolaborasi harian dibagi menjadi peran-peran modular berikut:

```text
  [ Client ] ──( Memberikan Perintah & Modul )──► [ Gemini AI ] (Code Generator)
                                                       │
                                            ( Menghasilkan Kode )
                                                       │
                                                       ▼
  [ Client ] ◄──( Visual Approved / Revisi )─── [ ChatGPT ] (Architecture Reviewer)
                                            ( Mengaudit Kode Berdasarkan SOP )
```

1. **Gemini AI (Lead Code Generator & Slicer):** Fokus penuh pada penulisan struktur file, implementasi visual, pembuatan komponen, serta penanganan revisi kilat antarmuka dari Client.
2. **ChatGPT (Lead Architecture Reviewer & Auditor):** Fokus penuh menjaga pintu gerbang kualitas (*Quality Gate*). Bertugas mengaudit kode, memberikan nilai objektif, mendeteksi *technical debt*, serta mengunci keputusan arsitektur agar selalu patuh pada Master Document.

---

## 4. Status Dokumen
🔒 **LOCKED** — Dokumen alur kerja versi 2.0.0 ini telah dibekukan sebagai standar kolaborasi operasional proyek Finansia.