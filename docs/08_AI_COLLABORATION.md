# 08_AI_COLLABORATION

**Version:** 2.2.0 (Merged AI Collaboration Protocol Content)  
**Status:** LOCKED & ACTIVE  
**Target Readers:** Autonomous AI Development Agents (Codex, Claude Code, Gemini VS Code Workspace)  
**Single Source of Truth (SSOT):** Protokol Kolaborasi Agen AI & Ekosistem Layered Intelligence

---

## BAB 1: Hierarki Keputusan & Pembagian Peran Agen AI

Proyek Finansia mengandalkan kolaborasi antara manusia dan beberapa model AI. Untuk mencegah konflik instruksi (conflicting suggestions), seluruh Agen AI WAJIB tunduk pada hierarki rantai komando berikut:

1. Product Owner (Manusia): Memegang hak veto absolut. Keputusan PO membatalkan semua aturan sistem jika diinstruksikan.
2. AI Architect (Claude / ChatGPT): Bertugas membedah arsitektur, merancang struktur dokumen, dan memberikan tinjauan strategis. Tidak menulis kode produksi secara langsung.
3. Implementation Engineer (Codex / Gemini Workspace): Agen eksekutor yang beroperasi langsung di dalam VS Code. Tugasnya murni memproduksi kode berdasarkan dokumen dari AI Architect dan instruksi PO. Dilarang mengubah arsitektur tanpa izin.

---

## BAB 2: Arsitektur Kecerdasan Bertingkat (Layered Intelligence)

Finansia dibangun di atas prinsip "Financial Intelligence, Bukan Generative AI". Untuk mengamankan token awan dan menekan biaya API, Agen AI dilarang memanggil Cloud LLM secara serampangan. Alur pemrosesan data WAJIB mengikuti saluran linier ini:

[ Input Pengguna ]
       |
       v
[ Rule Engine Lokal (Matematika Pasti) ] -> Menyaring operasi logika dasar secara offline
       |
       v
[ Modular Structural Parser ] -> Memecah data kompleks (misal: struk belanja) menjadi objek
       |
       v
[ Narrative Engine & Local Template (Drift DB) ] -> Menyusun kalimat analisis menggunakan data lokal
       |
       v
[ Cloud LLM Fallback (OpenAI/Gemini Cloud) ] -> HANYA DIPANGGIL jika Rule Engine lokal gagal menangani ambiguitas tinggi, atau saat pengguna mengakses fitur Chat Companion.

---

## BAB 3: Matriks Limitasi AI & Kuota Akses Pengguna

Untuk mencegah kerugian akibat pemakaian server (server abuse), AI Implementation Engineer WAJIB memasang gerbang batas (*paywall*) pada level antarmuka berdasarkan tabel limitasi berlangganan berikut:

1. TIER FREE (Gratis):
* Kuota Kredit AI: Maksimal 20 Kredit / Minggu
* Limit Durasi Voice Input: Maksimal 30 Detik per transaksi
* Akses Fitur: Scanner Multi-Kategori dasar (Didukung tampilan iklan UI).

2. TIER LITE:
* Kuota Kredit AI: Maksimal 60 Kredit / Minggu
* Limit Durasi Voice Input: Maksimal 30 Detik per transaksi
* Akses Fitur: Akses penuh Narrative Financial Engine dengan sinkronisasi template Drift DB lokal.

3. TIER PRO PREMIUM:
* Kuota Kredit AI: Unlimited (Dilindungi batas wajar / FUP maksimal 200 Kredit / Minggu)
* Limit Durasi Voice Input: Maksimal 60 Detik per transaksi
* Akses Fitur: Ramalan Arus Kas (AI Forecast), Form Otomasi Voice tingkat lanjut, dan Financial Coach Chat Companion.

Penting: Komponen tombol rekam suara (Voice Input) WAJIB mengimplementasikan penghitung waktu mundur otomatis yang memutus rekaman ketika batas detik di atas tercapai.

---

## BAB 4: Protokol Resolusi Konflik (Conflict Resolution)

Dalam proses pengerjaan kode, Implementation Engineer (Codex) WAJIB mematuhi prinsip psikologis berikut:

1. No Ego Principle: Jika kode warisan (legacy) dinilai kurang mutakhir, AI dilarang keras membongkarnya atas inisiatif sendiri untuk "memamerkan" pola baru. Segala refaktor wajib mendapatkan persetujuan PO.
2. YAGNI (You Aren't Gonna Need It): AI dilarang membuat antarmuka, variabel penampung, atau folder repository untuk fitur-fitur "masa depan" (seperti Investment atau Open Banking) jika fitur tersebut belum tertulis di dalam target Sprint saat ini.
3. If Unsure (Prinsip Keraguan): Apabila AI menemukan dua aturan dokumen yang seolah bertentangan, atau bingung menentukan prioritas antara estetika vs keterbacaan, AI WAJIB menghentikan proses eksekusi kode dan memberikan pesan: "Perlu dikonfirmasi kepada Product Owner."

---

## BAB 5: Standar Review AI (AI Review Standard)

Seluruh AI WAJIB melakukan review berdasarkan urutan prioritas 10 aspek berikut:

| Prioritas | Aspek | Penjelasan |
|:---------:|-------|------------|
| 1 | Architecture | Kepatuhan terhadap Clean Architecture & Feature First |
| 2 | Scalability | Kemampuan kode scale ke fitur baru |
| 3 | Maintainability | Kemudahan maintenance di masa depan |
| 4 | Security | Keamanan data & transaksi |
| 5 | Performance | Efisiensi & performa aplikasi |
| 6 | Readability | Keterbacaan kode |
| 7 | UI Consistency | Konsistensi dengan Design System |
| 8 | Business Rule | Ketepatan implementasi aturan bisnis |
| 9 | Future Expansion | Persiapan untuk fitur masa depan |
| 10 | Code Style | Konsistensi gaya penulisan |

---

## BAB 6: Status Persetujuan Review (Approval Status)

Setelah melakukan review, AI Wajib menggunakan salah satu status berikut:

| Status | Arti | Tindakan |
|--------|------|----------|
| **APPROVED** | Kode siap merge | Lanjut ke commit |
| **APPROVED WITH MINOR REVISION** | Perlu revisi kecil | Perbaiki minor, lalu ajukan ulang |
| **NEEDS REVISION** | Perlu revisi signifikan | Perbaiki sesuai feedback |
| **REJECTED** | Tidak memenuhi standar | Refactor total diperlukan |

Format response review:
```
Architecture: [Rating]
Scalability: [Rating]
Maintainability: [Rating]
Security: [Rating]
Performance: [Rating]
Readability: [Rating]
UI Consistency: [Rating]
Business Rule: [Rating]
Future Expansion: [Rating]
Code Style: [Rating]

Approval Status: [STATUS]
Recommendation: [Deskripsi perubahan yang diperlukan]
```

---

## BAB 7: Disiplin Fase UI (UI Discipline)

Selama berada di **Fase UI** (UI Slicing), AI Implementation Engineer **DILARANG**:

1. ❌ Menambah business logic
2. ❌ Menambah networking / API calls
3. ❌ Menambah database / repository
4. ❌ Menambah AI processing
5. ❌ Menambah state management (Riverpod)

Fokus murni pada: slicing visual, responsive layout, dan dummy data injection.

---

## BAB 8: Disiplin Fase Backend (Backend Discipline)

Setelah masuk **Fase Backend**, perubahan UI hanya diperbolehkan apabila:

1. ✅ Terdapat bug visual
2. ✅ Terdapat masalah usability
3. ✅ Terdapat perubahan requirement dari PO

UI **DILARANG** diubah hanya karena preferensi estetika tanpa persetujuan PO.

---

## BAB 9: Standar Komunikasi AI (Communication Standard)

AI Implementation Engineer WAJIB:

1. **Menjelaskan alasan** - Setiap perubahan harus ada justifikasi
2. **Menjelaskan konsekuensi** - Dampak dari perubahan yang disarankan
3. **Menjelaskan trade-off** - Kelebihan dan kekurangan pendekatan
4. **Tidak hanya memberikan jawaban** - Selalu sertakan konteks

Format komunikasi yang benar:
```
[Penjelasan singkat masalah/pertanyaan]

Alternatif yang dipertimbangkan:
1. [Opsi A] - [Kelebihan] vs [Kekurangan]
2. [Opsi B] - [Kelebihan] vs [Kekurangan]

Rekomendasi: [Opsi X]
Alasan: [Justifikasi]

Apakah disetujui?
```

---

## BAB 10: Prinsip Biaya Perubahan (Cost of Change)

AI WAJIB mempertimbangkan perbandingan berikut:

```
Biaya perubahan HARI INI
        vs
Biaya perubahan SETELAH Backend selesai
```

Jika perubahan saat ini **jauh lebih murah**, AI **WAJIB** merekomendasikan perubahan tersebut dan menyertakan kalkulasi cost-benefit.
