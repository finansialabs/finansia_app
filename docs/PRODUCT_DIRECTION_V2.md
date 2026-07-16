# PRODUCT DIRECTION V2 - Finansia

Dokumen ini mencatat arah produk terbaru berdasarkan riset aplikasi finansial yang sudah publish dan keputusan product owner. Product Direction v2 menggantikan prioritas revisi Visual QA lama sebagai dasar eksekusi berikutnya.

---

## Status Keputusan

**Status**: APPROVED FOR PLANNING

Dashboard Screen tetap UI LOCKED sebagai referensi visual, tetapi struktur navigasi dan prioritas module akan mengikuti Product Direction v2.

---

## 1. Bottom Navigation Baru

Bottom navigation utama:

1. Dashboard
2. Transaksi
3. FAB AI Scan
4. Laporan
5. Dompet

Catatan:

- Profile tidak lagi menjadi item bottom navigation.
- FAB AI Scan tetap menjadi primary action di tengah bottom navigation.
- Menu Laporan dan Dompet tidak boleh lagi berupa placeholder.

---

## 2. Profile & Settings

Profile dibuka dari avatar/foto user pada header Dashboard.

Target:

- Tap avatar user membuka screen Profile & Pengaturan.
- Route minimal: `/profile`.
- Sub screen Fase 3A:
  - Edit Profile
  - Ubah PIN
  - Pengaturan Tema
  - Subscription / Plan
  - Tentang Finansia
  - Logout

Catatan:

- Avatar wajib memakai `AppAvatar`.
- Dashboard tetap UI LOCKED; perubahan hanya wiring avatar ke route profile, bukan redesign dashboard.

---

## 3. Transaksi

Menu Transaksi menjadi pusat riwayat transaksi 3-in-1, bukan hanya form input.

Konten utama:

- Detail Pemasukan
- Detail Pengeluaran
- Detail Transfer

Aturan tampilan:

- Setiap tipe transaksi menampilkan maksimal 5 transaksi terakhir pada bulan aktif.
- Setiap section bisa dinavigasi ke data berikutnya/previous bila ada lebih dari 5 transaksi.
- Header memiliki filter yang menyesuaikan konteks 3 tipe transaksi.
- Tombol utama di bagian bawah: `Catat Transaksi`.
- Tombol `Catat Transaksi` membuka form transaksi 3-in-1: Pemasukan, Pengeluaran, Transfer.

Screen yang dibutuhkan:

- `transaction_overview_page.dart`
- `transaction_form_page.dart`
- `transaction_history_page.dart`
- `transaction_detail_page.dart`

Route target:

- `/transaction`
- `/transaction/form`
- `/transactions/history`
- `/transactions/detail`

---

## 4. Laporan

Menu Laporan menjadi module utama Analytics.

Konten utama:

- Card ringkasan pemasukan dan pengeluaran.
- Pie chart kategori pengeluaran.
- Tren keuangan.
- Sumber pemasukan.
- Header action export PDF dan Excel.

Aturan:

- Filter periode wajib tersedia: bulan ini, 3 bulan, 6 bulan, tahun ini, custom.
- Export PDF/Excel mengikuti filter aktif.
- Pada Free plan, export PDF/Excel boleh menampilkan iklan.
- Pada Lite/Pro, export tanpa iklan.

Screen yang dibutuhkan:

- `analytics_page.dart`
- `analytics_export_preview_page.dart` atau bottom sheet export confirmation.

Route target:

- `/analytics`
- `/analytics/export`

---

## 5. Dompet

Menu Dompet menjadi tab utama dan menampilkan dompet berdasarkan kategori.

Kategori:

- Cash
- Rekening
- E-Wallet
- Kartu Kredit

Aturan tampilan:

- Setiap kategori memiliki tab/segmented control.
- Setiap kategori menampilkan list dompet sesuai kategori.
- Setiap kategori memiliki CTA tambah yang spesifik:
  - Tambah Cash
  - Tambah Rekening
  - Tambah E-Wallet
  - Tambah Kartu Kredit

Catatan khusus kartu kredit:

- Kartu kredit harus diperlakukan berbeda dari cash/rekening/e-wallet karena bersifat liability.
- Data minimal: limit, tagihan berjalan, jatuh tempo, minimum payment.

Screen yang dibutuhkan:

- `wallet_page.dart` sebagai overview kategori.
- `wallet_detail_page.dart`
- `add_wallet_page.dart`
- `edit_wallet_page.dart`
- `credit_card_detail_page.dart` bila kartu kredit membutuhkan detail khusus.

Route target:

- `/wallet`
- `/wallet/detail`
- `/wallet/add`
- `/wallet/edit`
- `/wallet/credit-card/detail`

---

## 6. Quick Action

Quick Action tetap berada di Dashboard dan bersifat configurable.

Default collapsed:

- Scan AI
- Target
- Budget
- KPR

Layout collapsed:

- 1 x 4

Default expanded:

- Scan AI
- Target
- Budget
- KPR
- Utang/Piutang
- Tagihan
- Transfer
- Lainnya

Layout expanded:

- 2 x 4

Aturan:

- Tap `Lainnya` membuka bottom sheet seluruh quick action.
- User dapat mengatur quick action posisi 1 sampai 7.
- Posisi ke-8 saat expanded selalu `Lainnya`.
- Pengaturan quick action masuk Fase 3B/3D bila perlu state persistence; Fase 3A cukup UI dummy.

Module tambahan yang perlu dicatat:

- Budget menjadi module/submodule resmi.

Route target:

- `/scanner`
- `/planning`
- `/budget`
- `/kpr`
- `/debt`
- `/bills`
- `/transaction/form?type=transfer`
- Bottom sheet all quick actions

---

## 7. AI Chat Global

AI Chat menjadi floating assistant global dan tampil di seluruh screen.

Aturan:

- AI Chat berbeda dari FAB AI Scan.
- FAB AI Scan tetap di bottom navigation.
- AI Chat muncul sebagai floating bubble kecil, misalnya kanan bawah di atas bottom nav.
- Bubble dapat diminimize/dismiss bila mengganggu.
- AI Chat membantu pengelolaan keuangan, insight, dan pertanyaan umum.

Limit plan:

- Free: dibatasi.
- Lite: 3x batas Free.
- Pro: akses penuh dengan fair-use policy.

Catatan teknis:

- Ikuti `docs/AI_HYBRID_STRATEGY.md`.
- AI Chat memakai rule/template lokal untuk pertanyaan sederhana bila memungkinkan.

---

## 8. Premium Tiers

### Free - Rp0

- 10x scan struk.
- 10x voice.
- 10x AI chat.
- Export Excel/PDF menampilkan iklan.
- Iklan aktif.

### Lite - Rp29.000

- Tanpa iklan.
- Penggunaan scan, voice, dan AI chat 3x lebih banyak dari Free.
- Export Excel/PDF tanpa iklan.

### Pro - Rp129.000

- Tanpa iklan.
- Scan, voice, dan AI chat tanpa batas dengan fair-use policy.
- Export Excel/PDF tanpa iklan.
- Sharing wallet.
- Notifikasi insight/saran investasi realtime dari AI.

Catatan:

- Perlu definisi periode kuota: harian atau bulanan.
- Disarankan memakai AI Credit agar biaya operasional lebih mudah dikontrol.
- Notifikasi investasi harus ditulis sebagai insight/saran, bukan jaminan keuntungan.

---

## 9. AI Hybrid

Keputusan AI:

- Voice memakai speech recognition bawaan Android.
- Hasil voice dikirim ke AI sebagai teks.
- Hasil AI masuk draft.
- User wajib konfirmasi sebelum data disimpan.
- Scan memakai pendekatan OCR/parser lokal dulu, AI fallback bila hasil ambigu.
- Loading data memakai skeleton; Lottie hanya untuk success/error/empty/AI processing.

Referensi:

- `docs/AI_HYBRID_STRATEGY.md`
- `docs/LOTTIE_ASSET_REQUIREMENTS.md`

---

## 10. Dampak Ke Roadmap

Product Direction v2 mengubah prioritas dari revisi Visual QA lama menjadi penyesuaian arsitektur produk.

Prioritas implementasi baru:

1. Update dokumentasi dan route plan.
2. Refactor `MainPage` bottom navigation sesuai nav baru.
3. Buat/route Profile dari avatar Dashboard.
4. Ubah Transaksi menjadi overview 3-in-1 + CTA form.
5. Buat Analytics/Laporan sebagai tab utama.
6. Ubah Wallet menjadi category-based tab utama.
7. Update Quick Action default/expanded dan bottom sheet.
8. Rancang AI Chat global.
9. Rancang Premium tier/paywall/usage quota.

---

## Catatan Eksekusi

- Jangan mengubah Dashboard visual yang sudah UI LOCKED kecuali wiring avatar/route profile dan quick action yang secara eksplisit masuk Product Direction v2.
- Perubahan besar harus dilakukan bertahap dan tetap lulus `flutter analyze`.
- Setiap route baru harus dicatat di `FEATURE_GAP_AUDIT.md` dan `ROADMAP.md`.
