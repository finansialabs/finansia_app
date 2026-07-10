# SOP — Standar Operasional Prosedur Developer v2.0.0

## 1. Ruang Lingkup & Tujuan
Dokumen ini menjadi standar operasional resmi selama proses pengembangan aplikasi Finansia. Seluruh Developer (termasuk AI) wajib mengikuti SOP ini agar kualitas kode, dokumentasi, dan arsitektur tetap konsisten dan selaras secara mutlak dengan **MASTER_DOCUMENT_v2.0.0**.

---

## 2. Prosedur Pra-Coding & Slicing UI
Sebelum baris kode pertama ditulis untuk modul/sub-modul baru, Developer wajib melewati tahapan berikut:

1. **Pemetaan Folder Modul (Folder Mapping):**
   Developer wajib menjabarkan struktur pohon direktori fitur yang akan dibuat berdasarkan pola *Feature First* (lapisan `data`, `domain`, dan `presentation`).
2. **Meminta & Memverifikasi Aset:**
   Developer memverifikasi aset (ikon, ilustrasi, warna) kepada Client. Jika aset yang dibutuhkan belum ada, pengerjaan UI yang bergantung padanya ditunda.
3. **Agile Interactive UI Review (STANDAR BARU):**
   Proyek Finansia **tidak** mensyaratkan deskripsi teks tertulis yang mendetail untuk setiap isi layar sebelum coding. Proses review antarmuka dilakukan secara lincah (Agile):
   - Developer membangun draf visual awal berdasarkan *Design System* (`AppColors` & Material 3).
   - Client melakukan review visual secara langsung pada hasil *slicing*.
   - Segala penambahan, pengurangan, atau modifikasi elemen UI (menambah *field*, mengubah ikon, menggeser *padding*) diinstruksikan langsung oleh Client saat modul dikerjakan, dan Developer wajib merevisinya di detik itu juga.

---

## 3. Regulasi Penulisan Kode & Kepatuhan Arsitektur
Developer wajib tunduk pada hukum kebersihan kode (*clean code*) berikut:

1. **Kepatuhan Komponen Terpusat (Shared Components):**
   - **Wajib** menggunakan `AppAvatar` untuk merender foto profil pengguna.
   - **Wajib** menggunakan `CurrencyFormatter.rupiah(value)` untuk mengubah angka menjadi format Rupiah. Dilarang keras melakukan manipulasi string format uang secara manual di dalam widget.
2. **Disiplin Isolasi Mock Data (Data Dummy):**
   - Dilarang keras menginisialisasi *List data dummy* di dalam metode `build()` sebuah widget karena memicu pemborosan memori.
   - **Wajib** meletakkan data mock sebagai `static const` di luar kelas widget, atau dipisahkan ke direktori khusus `presentation/mock/`.
3. **Keamanan Tipe Data (Type Safety via Enums):**
   - Dilarang menggunakan *hardcoded String* untuk kondisi opsi terbatas (contoh: `if (gender == 'male')`).
   - **Wajib** menggunakan `enum` (contoh: `UserGender`, `TransactionType`) untuk menjamin keamanan sejak masa kompilasi (*compile-time safety*).
4. **Penerapan UI Bodoh (Dumb Widgets):**
   - Widget presentasi harus tetap pasif. Seluruh kalkulasi logika matematika (seperti perhitungan rasio progress) diselesaikan di lapisan *Controller/Model*.
5. **Standar Aplikasi Online-Only & Offline UX:**
   - Dilarang menulis kode database lokal (SQLite/Hive) untuk transaksi dan dilarang membuat fitur sinkronisasi/backup manual.
   - UI yang memuat data dari internet wajib menyiapkan struktur **Skeleton/Shimmer Loading** dan memunculkan **Persistent Offline Banner** berwarna Merah/Hitam di bagian bawah layar apabila koneksi internet terputus.

---

## 4. Batas Kualitas Kode (Quality Gate)
Sebuah tugas dinyatakan siap di-review apabila memenuhi kriteria:

1. **Bebas Error:** Lolos pemindaian kode tanpa *Error* atau *Warning*.
2. **API Modern:** Wajib menggunakan API Flutter Stable terkini (contoh: `withValues` bukan `withOpacity`).
3. **Kode Utuh:** Mengirim source code secara lengkap, tidak memotong/menyingkat fungsi penting, dan tidak merusak fungsi lama.
4. **Otomatisasi Terminal:** Wajib menjalankan perintah berikut di terminal sebelum serah terima:

   `dart format .`
   `flutter analyze`
   `flutter test` (jika ada unit test)


---

## 5. Disiplin Manajemen Git

Setiap kali satu sub-modul selesai dan disetujui (Approved) secara interaktif oleh Client, Developer wajib mengeksekusi:

1. `git status`
2. `git add .`
3. `git commit -m "feat(modul_name): deskripsi pekerjaan"`
4. `git push origin main`

---

## 6. Status Dokumen

🔒 **LOCKED** — SOP versi 2.0.0 ini telah dikunci sebagai landasan eksekusi Fase Sprint Refactor dan Fase 3A.
