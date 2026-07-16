# SPRINT REFACTOR CHECKLIST

**Version**: 1.0.0
**Status**: CODE COMPLETE - PRODUCT DIRECTION V2 PENDING
**Phase**: Sprint Refactor (Architecture Freeze)
**Owner**: Product Owner
**Reviewer**: ChatGPT & Gemini

**Reference:**
- MASTER_DOCUMENT.md
- ROADMAP.md
- WORKFLOW.md
- SOP.md
- ENGINEERING_STANDARD.md
- ARCHITECTURE_DECISION_RECORD.md
- AI_COLLABORATION_PROTOCOL.md

---

## Objective

Menyamakan pola seluruh proyek, menghilangkan technical debt, dan memastikan kepatuhan pada ADR sebelum integrasi backend.

## Out Of Scope

Sprint Refactor ini tidak boleh:

- Menambah fitur baru.
- Mengubah desain UI.
- Mengubah alur bisnis.
- Mengganti struktur Clean Architecture.
- Menambahkan package baru.
- Mengimplementasikan Riverpod.
- Menghubungkan Supabase.
- Mengimplementasikan AI.
- Mengubah navigasi aplikasi.

---

## Matriks Eksekusi File

| File Target | AppAvatar | Formatter | Theme | Mock Data | TODO Standard | Online Only | Status |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `dashboard_page.dart` | Done | Done | Done | Done | Done | - | Code Complete |
| `wallet_page.dart` | - | Done | Done | Done | - | - | Code Complete |
| `wallet_card.dart` | - | Done | Done | - | - | - | Code Complete |
| `transaction_page.dart` | - | Done | Done | - | - | - | Code Complete |
| `transaction forms` | - | - | Done | Done | Done | - | Code Complete |
| `scanner_result_form.dart` | - | Done | Done | Done | Done | - | Code Complete |
| `profile_page.dart` | Done | - | Done | - | Done | Done | Code Complete |
| `premium_paywall_banner.dart` | - | - | Done | - | - | Done | Code Complete |
| `kpr_result_card.dart` | - | Done | Done | - | Done | - | Code Complete |
| `auth_pages` & `onboarding` | - | - | Done | - | Done | - | Code Complete |
| `AppAvatar` | Done | - | Done | - | Done | - | Code Complete |
| `AppTheme` & `LanguageSelector` | - | - | Done | - | Done | - | Code Complete |

---

## Exit Criteria

- [x] Tidak ada `CircleAvatar` langsung untuk avatar user/profile di feature.
- [x] Formatter Rupiah manual di widget sudah dipusatkan ke `CurrencyFormatter.rupiah()`.
- [x] Warna hardcoded utama sudah dipetakan ke `AppColors`.
- [x] Mock data baru/aktif dipindahkan ke `presentation/mock/` bila sesuai.
- [x] Semua TODO aktif memakai format `TODO(Fase 3):`.
- [x] Tidak ada menu backup manual yang bertentangan dengan arsitektur Online-Only.
- [x] Lulus `flutter analyze` tanpa warning.
- [ ] Visual QA emulator: sudah dijalankan manual; revisi lama ditunda karena Product Direction v2. Detail ada di `docs/VISUAL_QA_REPORT.md`.
- [ ] Commit Git: belum dilakukan karena belum diminta.

---

## Catatan Gap

Gap fitur, module, submodule, screen, dan routing dicatat di `docs/FEATURE_GAP_AUDIT.md`.

## Catatan Visual QA

Visual QA manual sudah dilakukan, tetapi revisi visual lama ditunda karena Product Direction v2 mengubah navigasi dan struktur module.

Temuan utama:
- Bottom Nav akan diganti mengikuti Product Direction v2.
- Wallet, Scanner, KPR, dan Perencanaan tidak direvisi berdasarkan QA lama; perubahan akan mengikuti arah product baru.
- Profile dipindahkan dari bottom nav ke avatar Dashboard dan menjadi Profile & Settings.
- Tombol kembali sudah diperbaiki di kode dengan `AppBackButton`, perlu re-test visual.
- Efek press/ink pada tab transaksi sudah diperbaiki di kode, perlu re-test visual.

Detail lengkap dicatat di `docs/VISUAL_QA_REPORT.md`.
Product Direction v2 dicatat di `docs/PRODUCT_DIRECTION_V2.md`.

## Tahap Berikutnya

Gunakan `docs/PRODUCT_DIRECTION_V2.md` sebagai dasar eksekusi berikutnya.
