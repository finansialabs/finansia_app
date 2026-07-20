# FEATURE GAP AUDIT - Finansia

Dokumen ini mencatat gap fitur, module, submodule, screen, dan routing setelah Sprint Refactor global. Dashboard Screen berstatus UI LOCKED dan menjadi referensi visual untuk screen berikutnya.

---

## Ringkasan Status

- Sprint Refactor global: selesai pada level code hygiene utama.
- Visual QA manual: deferred by Product Direction v2. Detail ada di `docs/VISUAL_QA_REPORT.md`.
- Product Direction v2 menjadi dasar gap terbaru. Detail ada di `docs/PRODUCT_DIRECTION_V2.md`.
- Dashboard Screen: UI LOCKED, tidak masuk daftar refactor visual berikutnya.
- Fase berikutnya: Fase 3A UI Complete berdasarkan Product Direction v2.
- Route aktif saat ini: `/`, `/onboarding`, `/login`, `/register`, `/pin`, `/lockscreen`, `/biometric`, `/forgot-password`, `/main`, `/dashboard`, `/wallet`, `/transaction`, `/analytics`, `/kpr`, `/planning`, `/scanner`, `/profile`.
- Route yang belum ada: seluruh route detail/turunan Fase 3A.

---

## Product Direction v2 - Gap Utama

### Bottom Navigation

Perlu diubah menjadi:
- Dashboard
- Transaksi
- FAB AI Scan
- Laporan
- Dompet

Gap:
- Placeholder Laporan sudah diganti dengan `analytics_page.dart`.
- Dompet sudah menjadi tab utama.
- Profile sudah dihapus dari bottom nav dan dipindahkan ke avatar Dashboard.

### Profile Dari Avatar

Gap:
- Route `/profile` sudah tersedia.
- Wiring tap avatar Dashboard ke Profile & Settings sudah tersedia.
- Profile & Settings final.

### Transaksi Overview 3-in-1

Gap:
- `transaction_overview_page.dart`
- `transaction_form_page.dart`
- Section 5 transaksi terakhir bulan aktif untuk pemasukan, pengeluaran, transfer.
- Filter header yang menyesuaikan 3 tipe transaksi.
- CTA bawah `Catat Transaksi`.

### Laporan

Progress:
- Feature `analytics/` presentation awal sudah tersedia.
- `analytics_page.dart` sudah menggantikan placeholder Laporan.
- Summary pemasukan/pengeluaran, tren dummy, breakdown pengeluaran, dan sumber pemasukan sudah tersedia.
- Filter periode sudah disederhanakan menjadi Bulan Ini, 3 Bulan, Semua, dengan tombol filter tanggal custom.
- Tombol export sudah digabung menjadi satu menu pilihan `.pdf` dan `.xls`.

Sisa gap:
- Pie chart/chart final setelah strategi chart diputuskan.
- Export preview atau confirmation flow.

### Dompet Kategori

Gap:
- Cash.
- Rekening.
- E-Wallet.
- Kartu Kredit.
- CTA tambah spesifik per kategori.
- Kartu kredit perlu field limit, tagihan berjalan, jatuh tempo, minimum payment.

### Quick Action

Gap:
- Default 1x4: Scan AI, Target, Budget, KPR.
- Expanded 2x4: Scan AI, Target, Budget, KPR, Utang/Piutang, Tagihan, Transfer, Lainnya.
- Bottom sheet seluruh quick action.
- UI pengaturan posisi quick action 1-7.
- Module/route Budget.

### AI Chat Global

Gap:
- Floating AI Chat bubble global di semua screen.
- Plan-based usage limit.
- Integrasi dengan `docs/AI_HYBRID_STRATEGY.md`.

### Premium Tiers

Gap:
- Free, Lite, Pro plan.
- Usage quota/AI credit.
- Paywall/plan comparison.
- Export gating dengan iklan untuk Free.
- Sharing wallet untuk Pro.
- AI realtime insight notification untuk Pro.

---

## Screen Yang Sudah Ada

| Module | Screen Aktif | Route Aktif | Catatan |
| :--- | :--- | :--- | :--- |
| Onboarding | `splash_page.dart`, `onboarding_page.dart` | `/`, `/onboarding` | Core UI tersedia. |
| Auth | `login_page.dart`, `register_page.dart`, `pin_lock_screen_page.dart`, `lock_screen_page.dart`, `biometric_screen_page.dart`, `forgot_password_page.dart` | `/login`, `/register`, `/pin`, `/lockscreen`, `/biometric`, `/forgot-password` | Core UI tersedia. |
| Dashboard | `main_page.dart`, `dashboard_page.dart` | `/main`, `/dashboard` | UI LOCKED. |
| Wallet | `wallet_page.dart` | `/wallet` | Masuk bottom nav utama. |
| Transaction | `transaction_page.dart` | `/transaction` | Form pemasukan, pengeluaran, transfer tersedia sebagai tab. |
| Analytics / Laporan | `analytics_page.dart` | `/analytics` | Foundation laporan tersedia sebagai tab utama. |
| Scanner | `scanner_camera_page.dart`, `scanner_result_page.dart` | `/scanner` | Result page belum punya route langsung. |
| KPR | `kpr_calculator_page.dart` | `/kpr` | Kalkulator utama tersedia. |
| Planning | `planning_page.dart` | `/planning` | List target tabungan tersedia. |
| Profile | `profile_page.dart` | `/profile` | Dibuka dari avatar Dashboard, bukan bottom nav. |

---

## Gap Module, Submodule, Screen, Dan Routing

### Wallet

Status saat ini: module ada, screen utama ada, sub screen belum ada.

Kurang:
- `lib/features/wallet/presentation/pages/wallet_detail_page.dart`
- `lib/features/wallet/presentation/pages/add_wallet_page.dart`
- `lib/features/wallet/presentation/pages/edit_wallet_page.dart`
- Route `/wallet/detail`
- Route `/wallet/add`
- Route `/wallet/edit`

Masukan:
- Prioritaskan Wallet karena menjadi sumber data utama untuk transaksi.
- Detail wallet perlu menampilkan saldo, tipe dompet, histori transaksi ringkas, dan CTA edit.

### Transaction

Status saat ini: form transaksi 3-in-1 tersedia.

Kurang:
- `lib/features/transaction/presentation/pages/transaction_history_page.dart`
- `lib/features/transaction/presentation/pages/transaction_detail_page.dart`
- Route `/transactions/history`
- Route `/transactions/detail`

Masukan:
- History perlu search/filter dummy.
- Detail perlu menampilkan kategori, dompet, tanggal, nominal, tipe transaksi, dan catatan.

### Analytics / Laporan

Status saat ini: foundation `analytics_page.dart` sudah ada dan menggantikan placeholder Laporan di `MainPage`.

Kurang:
- `lib/features/analytics/data/`
- `lib/features/analytics/domain/`
- `analytics_export_preview_page.dart` atau bottom sheet export confirmation.
- Route `/analytics/export`
- Chart final setelah package/strategi chart diputuskan.

Masukan:
- Foundation Fase 3A sudah memuat summary cards, tren dummy, breakdown pengeluaran, sumber pemasukan, filter periode, filter tanggal custom, dan tombol export gabungan.

### Bills / Tagihan

Status saat ini: folder `bills/presentation/pages/` ada, tetapi data/domain dan screen belum ada.

Kurang:
- `lib/features/bills/data/`
- `lib/features/bills/domain/`
- `lib/features/bills/presentation/pages/bills_list_page.dart`
- `lib/features/bills/presentation/pages/bill_calendar_page.dart`
- `lib/features/bills/presentation/pages/add_subscription_page.dart`
- `lib/features/bills/presentation/pages/bill_detail_page.dart`
- Route `/bills`
- Route `/bills/calendar`
- Route `/bills/add`
- Route `/bills/detail`

Masukan:
- Gunakan list compact dengan badge status, tanggal jatuh tempo, nominal, siklus berulang, dan reminder dummy.

### Debt / Utang-Piutang

Status saat ini: struktur feature ada, tetapi screen belum ada.

Kurang:
- `lib/features/debt/presentation/pages/debt_list_page.dart`
- `lib/features/debt/presentation/pages/add_debt_page.dart`
- `lib/features/debt/presentation/pages/debt_detail_page.dart`
- Route `/debt`
- Route `/debt/add`
- Route `/debt/detail`

Masukan:
- Detail sebaiknya memuat pihak terkait, nominal, jatuh tempo, status, catatan, dan riwayat pembayaran dummy.

### Planning

Status saat ini: list target tabungan tersedia.

Kurang:
- `lib/features/planning/presentation/pages/saving_target_detail_page.dart`
- `lib/features/planning/presentation/pages/add_saving_target_page.dart`
- `lib/features/planning/presentation/pages/completed_targets_page.dart`
- Route `/planning/detail`
- Route `/planning/add`
- Route `/planning/completed`

Masukan:
- Detail target perlu progress, nominal target, nominal terkumpul, deadline, dan aktivitas kontribusi dummy.

### Profile

Status saat ini: profile utama tersedia via route `/profile` dan dibuka dari avatar Dashboard.

Kurang:
- `lib/features/profile/presentation/pages/edit_profile_page.dart`
- `lib/features/profile/presentation/pages/change_pin_page.dart`
- `lib/features/profile/presentation/pages/theme_settings_page.dart`
- `lib/features/profile/presentation/pages/about_page.dart`
- Route `/profile/edit`
- Route `/profile/change-pin`
- Route `/profile/theme`
- Route `/profile/about`

Masukan:
- Edit profile wajib memakai `AppAvatar`.
- Theme settings cukup UI dummy pada Fase 3A.

### KPR

Status saat ini: kalkulator utama tersedia.

Kurang:
- `lib/features/kpr/presentation/pages/kpr_history_page.dart`
- `lib/features/kpr/presentation/pages/kpr_result_detail_page.dart`
- Route `/kpr/history`
- Route `/kpr/result-detail`

Masukan:
- Detail hasil perlu ringkasan cicilan, total bunga, total pembayaran, dan tabel/list amortisasi dummy 240 bulan.

### Scanner / AI

Status saat ini: scanner camera dan scanner result tersedia.

Kurang:
- Route langsung `/scanner/result`
- AI Voice Input UI ditunda ke Fase 3E.
- Itemized OCR parsing ditunda ke Fase 3E.

Masukan:
- Untuk Fase 3A, cukup pertahankan flow OCR dummy dan jangan implementasikan AI logic aktif.
- Voice input memakai speech recognition default bawaan Android, bukan cloud transcription sebagai default.
- Hasil voice dikirim ke AI sebagai teks untuk parsing transaksi, lalu disimpan sebagai draft.
- User wajib melakukan konfirmasi sebelum hasil voice/AI disimpan menjadi transaksi.

---

## Prioritas Eksekusi Berikutnya

1. Wallet: detail, tambah, edit, route.
2. Transaction: history, detail, route.
3. Analytics: export preview, data/domain, chart final.
4. Bills: lengkapi struktur data/domain, list, kalender, tambah, detail, route.
5. Debt: list, tambah, detail, route.
6. Planning: detail, tambah, completed, route.
7. Profile: edit, change PIN, theme, about.
8. KPR: history, result detail, route.

---

## Catatan Gate

- Jangan ubah Dashboard Screen kecuali ada instruksi eksplisit.
- Semua screen Fase 3A harus memakai referensi visual Dashboard UI LOCKED.
- Semua nominal harus memakai `CurrencyFormatter.rupiah()`.
- Semua avatar user harus melalui `AppAvatar`.
- Semua warna harus memakai `AppColors`.
- Background default screen harus memakai `AppDefaultBackground` dengan `bg_dashboard.png`; onboarding dan screen dengan background khusus boleh override.
- Efek liquid glass harus melalui `AppGlassSurface` dan dibatasi untuk hero card Dashboard, menu 3-in-1/segmented control, filter, tombol export, dan notification, mengikuti `docs/FINANSIA_LIQUID_GLASS_STANDARD.md`.
- Semua route baru harus dicatat ulang di audit ini dan `ROADMAP.md`.
- Loading state seluruh screen memakai skeleton; kebutuhan Lottie dicatat di `docs/LOTTIE_ASSET_REQUIREMENTS.md`.
