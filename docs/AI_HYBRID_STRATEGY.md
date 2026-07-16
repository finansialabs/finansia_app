# AI HYBRID STRATEGY - Finansia

Dokumen ini mencatat strategi penggunaan AI hybrid untuk menekan biaya operasional tanpa mengorbankan pengalaman pengguna.

---

## Prinsip Utama

- Gunakan proses lokal/default device terlebih dahulu.
- Kirim ke AI hanya data yang sudah diringkas atau hasil ekstraksi teks.
- Simpan hasil AI sebagai draft, bukan transaksi final.
- User wajib mengonfirmasi sebelum data disimpan.
- Loading data umum memakai skeleton; Lottie dipakai untuk feedback dan AI processing.

---

## Voice Input

Voice input menggunakan speech recognition default bawaan Android sebagai jalur utama.

Alur:

1. User menekan input suara.
2. Android speech recognizer menangkap suara dan menghasilkan teks.
3. Rule-based parser lokal mencoba membaca teks menjadi draft transaksi.
4. Jika teks ambigu, teks dikirim ke AI text parser.
5. AI mengembalikan draft transaksi terstruktur.
6. User melihat review form.
7. User wajib konfirmasi sebelum transaksi disimpan.

Catatan:

- Cloud transcription bukan default.
- Cloud transcription hanya boleh menjadi fallback bila kualitas speech recognition bawaan Android tidak memadai dan user/plan mengizinkan.
- AI tidak menerima audio mentah pada flow default.

---

## Scan AI

Scan AI menggunakan pendekatan hybrid.

Alur:

1. Image preprocessing di device bila tersedia.
2. OCR lokal/device bila tersedia.
3. Rule-based parser lokal membaca hasil OCR.
4. AI text parser dipakai bila confidence rendah atau struktur struk kompleks.
5. Hasil masuk review form.
6. User wajib konfirmasi sebelum transaksi disimpan.

---

## AI Chat

AI Chat menjadi asisten finansial berbasis teks.

Aturan:

- Pertanyaan sederhana dijawab dengan rule/template lokal bila memungkinkan.
- AI cloud dipakai untuk pertanyaan yang membutuhkan reasoning, ringkasan, atau insight.
- Plan Free dan Lite memakai limit/credit.
- Plan Pro mendapat akses lebih luas dengan fair-use policy.

---

## Konfirmasi User

Semua output AI yang mengubah data keuangan harus melewati review user.

Wajib konfirmasi untuk:

- Transaksi dari scan struk.
- Transaksi dari voice input.
- Perubahan kategori/dompet dari AI.
- Rekomendasi budget yang akan diterapkan.
- Pengingat/tagihan yang dibuat otomatis.

---

## Dampak Biaya

Strategi ini mengurangi biaya karena:

- Voice tidak mengirim audio ke cloud secara default.
- Scan tidak mengirim gambar mentah ke AI secara default.
- AI menerima teks ringkas, bukan media besar.
- Rule parser lokal menangani kasus sederhana.

---

## Catatan Implementasi Fase

- Fase 3A: cukup siapkan UI/draft flow.
- Fase 3B: state management untuk draft dan confirmation state.
- Fase 3C/3D: data/domain/backend untuk menyimpan transaksi final.
- Fase 3E: aktivasi AI parser, voice input, OCR itemized parsing, dan quota/credit plan.
