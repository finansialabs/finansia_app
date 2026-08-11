# 10_ROADMAP_AND_CHECKLIST

**Version:** 2.2.0 (Merged Product Direction & Feature Gap Content)  
**Status:** LOCKED & ACTIVE  
**Target Readers:** Autonomous AI Development Agents (Codex, Claude Code, Gemini VS Code Workspace)  
**Single Source of Truth (SSOT):** Peta Jalan Eksekusi dan Matriks Penuntasan Tugas

---

## BAB 1: Status Fase Global (Hybrid Approach Roadmap)

Pengembangan Finansia meninggalkan pola linier klasik dan menggunakan pendekatan Hybrid (Sprint Refactor -> UI Complete -> Backend Complete). Berikut adalah status fase proyek secara global:

[LOCKED] FASE 1: Inisialisasi & Fondasi
* Setup Flutter, Clean Architecture, Environment (.env), Design System dasar.

[LOCKED] FASE 2: Core UI Slicing
* Slicing antarmuka utama (Splash, Onboarding, Auth, Dashboard, Wallet List, Form 3-in-1).

[LOCKED] SPRINT REFACTOR (Architecture Freeze)
* Membersihkan technical debt dari Fase 2.
* Merapikan kode agar sesuai dengan 04_ARCHITECTURE dan 05_ENGINEERING_STANDARD.
* Exit gate teknis selesai pada 27 Juli 2026.

[CURRENT] FASE 3A: UI Complete
* Penyelesaian UI untuk seluruh sub-module Kategori A dan B (Detail Dompet, Edit Profil, Utang-Piutang, Kalkulator Cicilan, Laporan, Tagihan).

[PENDING] FASE 3B & 3C: Domain, Data Layer, & Local State
* Membangun entitas, usecase, kontrak repository.
* Mengintegrasikan flutter_riverpod.

[PENDING] FASE 3D: Integrasi Real-time Backend (Supabase)
* Autentikasi, RLS, dan operasi CRUD realtime Supabase. Implementasi Offline UX Guard.

[PENDING] FASE 3E: Advanced AI Features & Extras
* Itemized Parsing OCR Scanner, Speech-to-Text Voice Input, Narrative Engine, Limitasi Kuota.

---

## BAB 2: Objektif Sprint Refactor (Selesai)

Sprint Refactor telah melewati exit gate. Ketentuan berikut tetap menjadi standar wajib selama Fase 3A agar screen baru tidak mengembalikan technical debt yang sudah dibersihkan.

Fokus Pembersihan:
1. AppAvatar: Dilarang menggunakan CircleAvatar/Image langsung, wajib menggunakan Shared Component AppAvatar.
2. Formatter: Dilarang memformat mata uang secara lokal, wajib memanggil CurrencyFormatter.rupiah().
3. AppColors: Dilarang menggunakan warna hardcode (Colors.green, 0xFF...), wajib memanggil token AppColors.
4. Mock Data: Memindahkan data dummy dari dalam fungsi build() komponen anak (Child Widget) ke tingkat Parent atau memisahkannya secara khusus.

---

## BAB 3: Matriks Eksekusi File Refaktor

Berikut adalah daftar file target yang WAJIB dibersihkan selama Sprint Refactor ini. AI Agents harus memeriksa dan membersihkan file ini satu per satu:

1. [x] dashboard_page.dart -> Pembersihan: Avatar, Formatter, Theme, Mock Data, TODO.
2. [x] wallet_page.dart -> Pembersihan: Formatter, Theme, Mock Data.
3. [x] wallet_card.dart -> Pembersihan: Formatter, Theme.
4. [x] transaction_page.dart -> Pembersihan: Formatter, Theme.
5. [x] scan_result_form.dart -> Pembersihan: Formatter, Theme.

(Catatan: Beri tanda "[x]" secara mandiri ketika file telah selesai direfaktor dan diverifikasi).

---

## BAB 4: Sprint Refactor Exit Criteria (Gate)

Sprint Refactor baru dapat dinyatakan SELESAI dan tim diperbolehkan maju ke Fase 3A apabila seluruh syarat kelulusan (Exit Gate) di bawah ini terpenuhi:

[x] Tidak ada penggunaan CircleAvatar, SvgPicture, atau Image langsung untuk avatar user di luar shared component AppAvatar.
[x] Tidak ada formatter Rupiah manual lokal (contoh: "Rp $...").
[x] Tidak ada hardcoded color di dalam UI (Colors.green, Colors.grey, dll).
[x] Tidak ada inisialisasi mock data di dalam fungsi build() pada StatelessWidget.
[x] Semua TODO menggunakan standar format: // TODO(Fase 3A): atau // TODO(Fase 3D):.
[x] Tidak ada modul/fitur yang bertentangan dengan arsitektur Online-Only.
[x] Lulus kompilasi `flutter analyze` dengan status mutlak ZERO WARNINGS & ZERO ISSUES.
[x] Hasil visual antarmuka identik dengan sebelum refactor; perubahan penutup hanya substitusi token bernilai sama dan relokasi inisialisasi tanpa perubahan layout.

Catatan verifikasi 27 Juli 2026: `flutter analyze` lulus tanpa warning/issue dan `git diff --check` lulus. Test suite saat ini hanya berisi dummy test; widget dan integration test nyata dijadwalkan pada pengembangan fitur.

---

## BAB 5: Premium Tiers & AI Chat Global Specs

### 5.1 Premium Tiers

| Tier | Harga | Kuota AI | Fitur |
|:----:|:-----:|:--------:|:------|
| **Free** | Rp0 | 10x scan, 10x voice, 10x chat | Export dengan iklan |
| **Lite** | Rp29.000/bulan | 3x lebih banyak dari Free | Tanpa iklan, export tanpa iklan |
| **Pro** | Rp129.000/bulan | Unlimited (fair-use) | Sharing wallet, AI insight notification |

### 5.2 AI Chat Global Specs
- Floating bubble di kanan bawah, di atas bottom nav
- Minimizable/dismissible bila mengganggu
- Plan-based usage limit
- Membantu pengelolaan keuangan, insight, dan pertanyaan umum
- Free: dibatasi
- Lite: 3x batas Free
- Pro: akses penuh dengan fair-use policy

### 5.3 Quick Action Layout Specs
**Default collapsed (1x4):**
- Scan AI
- Target
- Budget
- KPR

**Default expanded (2x4):**
- Scan AI
- Target
- Budget
- KPR
- Utang/Piutang
- Tagihan
- Transfer
- Lainnya

### 5.4 Bottom Navigation Layout Specs
**Main Navigation (5 tabs + FAB):**
- Beranda (Dashboard)
- Transaksi
- [AI Scan FAB]
- Tagihan (Bills)
- Laporan (Analytics)
- Dompet (Wallet)

**Quick Action Grid:**
- Pemasukan
- Pengeluaran
- Transfer
- Dompet
- KPR
- Tagihan
- Laporan
- Target
- Scan AI
- Utang
- Profil

---

## BAB 6: Feature Gap Audit (Routes & Pages)

### 6.1 Route Aktif Saat Ini (30 routes)
```
/, /onboarding, /login, /register, /pin, /lockscreen, /biometric,
/forgot-password, /main, /dashboard, /wallet, /wallet/detail,
/wallet/add, /wallet/edit, /transaction, /transactions/history,
/transactions/detail,
/analytics, /analytics/export, /bills, /bills/calendar, /bills/add,
/bills/detail, /kpr, /planning, /scanner, /profile,
/debt, /debt/detail, /debt/add
```

### 6.2 Gap Routes per Module

| Module | Route | Status |
|--------|-------|--------|
| **Wallet** | `/wallet/detail` | ✅ IMPLEMENTED |
| | `/wallet/add` | ✅ IMPLEMENTED |
| | `/wallet/edit` | ✅ IMPLEMENTED |
| **Transaction** | `/transactions/history` | ✅ IMPLEMENTED & VISUAL QA PASSED |
| | `/transactions/detail` | ✅ IMPLEMENTED & VISUAL QA PASSED |
| **Bills** | `/bills` | ✅ IMPLEMENTED & VISUAL QA PASSED |
| | `/bills/calendar` | ✅ IMPLEMENTED & VISUAL QA PASSED |
| | `/bills/add` | ✅ IMPLEMENTED & VISUAL QA PASSED |
| | `/bills/detail` | ✅ IMPLEMENTED & VISUAL QA PASSED |
| **Debt** | `/debt` | ✅ IMPLEMENTED |
| | `/debt/add` | ✅ IMPLEMENTED |
| | `/debt/detail` | ✅ IMPLEMENTED |
| **Planning** | `/planning/detail` | ❌ MISSING |
| | `/planning/add` | ❌ MISSING |
| | `/planning/completed` | ❌ MISSING |
| **Profile** | `/profile/edit` | ❌ MISSING |
| | `/profile/change-pin` | ❌ MISSING |
| | `/profile/theme` | ❌ MISSING |
| | `/profile/about` | ❌ MISSING |
| **KPR** | `/kpr/history` | ❌ MISSING |
| | `/kpr/result-detail` | ❌ MISSING |
| **Scanner** | `/scanner/result` | ❌ MISSING |
| **Analytics** | `/analytics/export` | ✅ IMPLEMENTED & VISUAL QA PASSED |

### 6.3 Gap Pages per Module

| Module | Page | Status |
|--------|------|--------|
| **Wallet** | `wallet_detail_page.dart` | ✅ IMPLEMENTED |
| | `add_wallet_page.dart` | ✅ IMPLEMENTED |
| | `edit_wallet_page.dart` | ✅ IMPLEMENTED |
| **Transaction** | `transaction_history_page.dart` | ✅ IMPLEMENTED & VISUAL QA PASSED |
| | `transaction_detail_page.dart` | ✅ IMPLEMENTED & VISUAL QA PASSED |
| **Analytics** | `analytics_export_page.dart` | ✅ IMPLEMENTED & VISUAL QA PASSED |
| **Bills** | `bills_list_page.dart` | ✅ IMPLEMENTED & VISUAL QA PASSED |
| | `bill_calendar_page.dart` | ✅ IMPLEMENTED & VISUAL QA PASSED |
| | `add_bill_page.dart` | ✅ IMPLEMENTED & VISUAL QA PASSED |
| | `bill_detail_page.dart` | ✅ IMPLEMENTED & VISUAL QA PASSED |
| **Debt** | `debt_list_page.dart` | ✅ IMPLEMENTED |
| | `add_debt_page.dart` | ✅ IMPLEMENTED |
| | `debt_detail_page.dart` | ✅ IMPLEMENTED |
| **Planning** | `saving_target_detail_page.dart` | ❌ MISSING |
| | `add_saving_target_page.dart` | ❌ MISSING |
| | `completed_targets_page.dart` | ❌ MISSING |
| **Profile** | `edit_profile_page.dart` | ❌ MISSING |
| | `change_pin_page.dart` | ❌ MISSING |
| | `theme_settings_page.dart` | ❌ MISSING |
| | `about_page.dart` | ❌ MISSING |
| **KPR** | `kpr_history_page.dart` | ❌ MISSING |
| | `kpr_result_detail_page.dart` | ❌ MISSING |

### 6.4 Prioritas Eksekusi Fase 3A
1. [x] Wallet: detail, tambah, edit
2. [x] Transaction: history, detail
3. [x] Analytics: export preview, data/domain, chart final
4. [x] Bills: struktur data/domain, list, kalender, tambah, detail
5. [x] Debt: list, tambah, detail
6. [ ] Planning: detail, tambah, completed
7. [ ] Profile: edit, change PIN, theme, about
8. [ ] KPR: history, result detail

---

## BAB 7: Catatan Gate

Catatan verifikasi 29 Juli 2026: modul riwayat dan detail transaksi lulus
`dart format .`, `flutter analyze`, 13 automated tests, debug APK build,
serta Visual QA pada perangkat Android fisik tanpa overflow atau error runtime.

Catatan verifikasi 30 Juli 2026: Analytics completion lulus `flutter analyze`,
23 automated tests, widget QA viewport 360x800, debug APK build, serta Visual QA
pada perangkat Android fisik SM-G990E. Filter periode, hide saldo, date picker,
preview export PDF/XLS, chart, scroll, dan navigasi kategori ke riwayat transaksi
lulus tanpa overflow maupun error runtime. Regression test ditambahkan untuk
filter awal riwayat transaksi dari route Analytics.

Catatan verifikasi 30 Juli 2026: Bills Management lulus `dart format .`,
`flutter analyze`, 34 automated tests, debug APK build, serta Visual QA pada
perangkat Android fisik SM-G990E. Quick Action Tagihan, daftar dan filter,
kalender dan agenda, form tambah, detail, dialog konfirmasi, serta mutasi tandai
lunas lulus tanpa overflow maupun error runtime. Integrasi transaksi/saldo dan
backend tetap dijadwalkan pada Fase 3D. Aset Lottie `bill_empty.json` dan
`bill_paid.json` belum tersedia; UI sementara memakai fallback Material dan
SnackBar.

Catatan verifikasi 30 Juli 2026: standardisasi header kontekstual dan viewport
bottom navigation lulus `flutter analyze`, 39 automated tests, serta Visual QA
pada perangkat Android fisik SM-G990E melalui Start Debugging/Hot Reload/Hot
Restart VS Code. Tagihan dan seluruh screen turunan memakai header detail;
Transaksi, Laporan, dan Dompet berubah antara header main/detail berdasarkan
konteks bottom navigation atau Quick Action. Konten Dashboard, Transaksi,
Laporan, dan Dompet keluar dari viewport sebelum mencapai FAB atau navbar.

Catatan verifikasi 12 Agustus 2026: Debt Management lulus `flutter analyze`,
debug APK build, serta Visual QA pada perangkat Android fisik SM-G990E.
Implementasi mencakup:
- Domain layer: DebtEntity, DebtRepository interface, GetDebts/GetDebtDetail/AddDebt/UpdateDebt use cases
- Data layer: DebtModel, DebtMockDataSource, DebtRepositoryImpl
- Presentation layer: DebtListPage, DebtDetailPage, AddDebtPage, DebtController, DebtState
- Bottom navigation: Debt ditambahkan ke quick actions
- Routes: /debt, /debt/detail, /debt/add
- UI/UX mengikuti pola yang sudah ada ( Bills sebagai referensi )

1. Dashboard tetap **UI LOCKED** dan tidak masuk daftar redesign
2. Screen baru wajib menggunakan `CurrencyFormatter`, `AppAvatar`, `AppColors`
3. Background default menggunakan `bg_dashboard.png` melalui `AppDefaultBackground`
4. Liquid Glass mengikuti aturan di `09_DESIGN_SYSTEM.md` BAB 6
5. Route baru wajib dicatat di dokumentasi ini
6. Loading state seluruh screen menggunakan skeleton
7. Lottie hanya untuk success, error, empty state, AI processing
8. Header mengikuti FIN-ADR-021: layout utama hanya aktif di dalam shell bottom
   nav; route standalone/Quick Action memakai layout detail dan tombol kembali

---

## BAB 8: Lock Policy
Berkas 10_ROADMAP_AND_CHECKLIST.md ini bersifat LOCKED untuk modifikasi struktur, namun status penugasan ([ ] menjadi [x]) bersifat ACTIVE dan wajib diperbarui oleh pengembang atau AI setiap kali sebuah tahapan selesai dieksekusi.
