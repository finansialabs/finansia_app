# LOTTIE ASSET REQUIREMENTS - Finansia

Dokumen ini mencatat kebutuhan Lottie untuk Finansia. Standar utama: loading data seluruh screen menggunakan skeleton, sedangkan Lottie dipakai untuk feedback, empty state, AI processing, dan momen transisi singkat.

---

## Aturan Penggunaan

- Loading data screen, list, card, chart, wallet, transaksi, dan laporan memakai skeleton.
- Lottie tidak digunakan untuk menu, tab, toolbar, quick action icon, atau icon navigasi.
- Lottie boleh digunakan untuk success, error, empty state, scanner processing, voice wave, dan premium feedback.
- Dashboard Screen berstatus UI LOCKED; jangan menambah Lottie baru ke dashboard kecuali ada instruksi eksplisit.
- Ukuran file Lottie harus ringan dan tidak mengandung raster besar bila tidak perlu.

---

## Asset Yang Sudah Ada

| File | Status | Lokasi Pakai | Catatan |
| :--- | :--- | :--- | :--- |
| `ai_scan_anim_white.json` | Ada | FAB AI Scan di `MainPage` | Dipertahankan. Dashboard tetap UI LOCKED. |

---

## Core Feedback

| File Lottie | Prioritas | Dipakai Untuk | Module |
| :--- | :---: | :--- | :--- |
| `success.json` | Wajib | Feedback aksi berhasil umum | Shared |
| `error.json` | Wajib | Error umum, validasi gagal, request gagal | Shared |
| `empty_state.json` | Wajib | Empty state generik bila tidak ada asset khusus | Shared |
| `warning.json` | Opsional | Peringatan non-fatal, jatuh tempo, limit hampir tercapai | Shared |
| `confirmation_success.json` | Opsional | Konfirmasi simpan/update/delete berhasil | Shared |

---

## Scanner & AI

| File Lottie | Prioritas | Dipakai Untuk | Module |
| :--- | :---: | :--- | :--- |
| `scanner_processing.json` | Wajib | OCR sedang memproses struk | Scanner |
| `scanner_success.json` | Wajib | Struk berhasil dibaca | Scanner |
| `scanner_failed.json` | Wajib | Struk blur/tidak terbaca | Scanner |
| `receipt_empty.json` | Opsional | Tidak ada hasil OCR/item struk | Scanner |
| `voice_wave.json` | Wajib Fase 3E | Voice input sedang mendengarkan melalui speech recognition bawaan Android | AI / Voice |
| `voice_processing.json` | Wajib Fase 3E | Teks hasil voice sedang diproses menjadi draft transaksi | AI / Voice |
| `ai_insight_generated.json` | Opsional Fase 3E | Insight/rekomendasi berhasil dibuat | AI / Analytics |

---

## Authentication & Security

| File Lottie | Prioritas | Dipakai Untuk | Module |
| :--- | :---: | :--- | :--- |
| `pin_success.json` | Opsional | PIN berhasil dibuat/diubah | Auth / Profile |
| `pin_error.json` | Opsional | PIN salah atau tidak cocok | Auth / Profile |
| `biometric_scan.json` | Opsional | Biometric prompt/scan state | Auth |
| `password_reset_sent.json` | Opsional | Link reset password terkirim | Auth |
| `session_expired.json` | Opsional Fase 3D | Sesi habis dan perlu login ulang | Auth |

---

## Wallet

| File Lottie | Prioritas | Dipakai Untuk | Module |
| :--- | :---: | :--- | :--- |
| `wallet_empty.json` | Wajib | Belum ada dompet | Wallet |
| `wallet_added.json` | Opsional | Dompet berhasil dibuat | Wallet |
| `wallet_updated.json` | Opsional | Dompet berhasil diedit | Wallet |
| `wallet_transfer_success.json` | Opsional | Transfer antar dompet berhasil | Wallet |

---

## Transaction

| File Lottie | Prioritas | Dipakai Untuk | Module |
| :--- | :---: | :--- | :--- |
| `transaction_empty.json` | Wajib | Belum ada transaksi/history kosong | Transaction |
| `income_success.json` | Opsional | Pemasukan tersimpan | Transaction |
| `expense_success.json` | Opsional | Pengeluaran tersimpan | Transaction |
| `transfer_success.json` | Opsional | Transfer tersimpan | Transaction |
| `transaction_deleted.json` | Opsional | Transaksi berhasil dihapus | Transaction |

---

## Planning

| File Lottie | Prioritas | Dipakai Untuk | Module |
| :--- | :---: | :--- | :--- |
| `target_empty.json` | Wajib | Belum ada target tabungan | Planning |
| `target_created.json` | Opsional | Target tabungan berhasil dibuat | Planning |
| `target_completed.json` | Wajib | Target tabungan tercapai | Planning |
| `saving_progress.json` | Opsional | Momen kontribusi/progress target | Planning |

---

## Bills & Subscription

| File Lottie | Prioritas | Dipakai Untuk | Module |
| :--- | :---: | :--- | :--- |
| `bill_empty.json` | Wajib | Belum ada tagihan/langganan | Bills |
| `bill_paid.json` | Wajib | Tagihan berhasil dilunasi | Bills |
| `bill_due.json` | Opsional | Tagihan mendekati jatuh tempo | Bills |
| `subscription_added.json` | Opsional | Langganan berhasil dibuat | Bills |

---

## Debt

| File Lottie | Prioritas | Dipakai Untuk | Module |
| :--- | :---: | :--- | :--- |
| `debt_empty.json` | Wajib | Belum ada utang/piutang | Debt |
| `debt_added.json` | Opsional | Utang/piutang berhasil dicatat | Debt |
| `debt_paid.json` | Wajib | Utang/piutang selesai/lunas | Debt |
| `debt_reminder.json` | Opsional | Pengingat jatuh tempo utang/piutang | Debt |

---

## Analytics & Export

| File Lottie | Prioritas | Dipakai Untuk | Module |
| :--- | :---: | :--- | :--- |
| `report_empty.json` | Wajib | Belum ada data laporan | Analytics |
| `insight_empty.json` | Opsional | Belum ada insight | Analytics |
| `export_success.json` | Wajib Fase 3E | PDF/CSV berhasil dibuat | Analytics / Export |
| `export_error.json` | Wajib Fase 3E | PDF/CSV gagal dibuat | Analytics / Export |

---

## Premium / PRO

| File Lottie | Prioritas | Dipakai Untuk | Module |
| :--- | :---: | :--- | :--- |
| `premium_unlock.json` | Opsional | Upgrade PRO berhasil | Profile / Premium |
| `premium_badge.json` | Opsional | Aksen paywall/banner PRO | Profile / Premium |
| `crown_sparkle.json` | Opsional | Micro-interaction PRO | Profile / Premium |

---

## Rekomendasi Minimum Fase 3A

Jika ingin mulai hemat asset, siapkan minimum berikut:

1. `success.json`
2. `error.json`
3. `empty_state.json`
4. `scanner_processing.json`
5. `scanner_success.json`
6. `scanner_failed.json`
7. `wallet_empty.json`
8. `transaction_empty.json`
9. `target_empty.json`
10. `target_completed.json`
11. `bill_empty.json`
12. `bill_paid.json`
13. `debt_empty.json`
14. `debt_paid.json`
15. `report_empty.json`

---

## Struktur Folder Asset

```text
assets/lotties/
  ai_scan_anim_white.json
  success.json
  error.json
  empty_state.json
  scanner_processing.json
  scanner_success.json
  scanner_failed.json
  wallet_empty.json
  transaction_empty.json
  target_empty.json
  target_completed.json
  bill_empty.json
  bill_paid.json
  debt_empty.json
  debt_paid.json
  report_empty.json
```

---

## Catatan Implementasi

- Semua pemanggilan Lottie harus melalui widget wrapper shared bila pola penggunaannya berulang.
- Empty state screen Fase 3A boleh memakai Lottie, tetapi loading awal tetap skeleton.
- Success/error singkat sebaiknya muncul di dialog/bottom sheet/snackbar custom, bukan mengganti seluruh screen kecuali flow membutuhkan confirmation page.
- Voice input tidak memakai cloud transcription sebagai default. Audio ditranskripsi oleh fitur bawaan Android, lalu teks dikirim ke AI parser dan wajib dikonfirmasi user sebelum disimpan.
