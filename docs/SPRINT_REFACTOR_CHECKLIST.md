# SPRINT REFACTOR CHECKLIST

**Version** : 1.0.0
**Status** : 🔒 LOCKED
**Phase** : Sprint Refactor (Architecture Freeze)
**Owner** : Product Owner
**Reviewer** : ChatGPT & Gemini

**Reference:**
- MASTER_DOCUMENT.md
- ROADMAP.md
- WORKFLOW.md
- SOP.md
- ENGINEERING_STANDARD.md
- ARCHITECTURE_DECISION_RECORD.md
- AI_COLLABORATION_PROTOCOL.md

---

## 🎯 Objective
Menyamakan pola seluruh proyek, menghilangkan *technical debt*, dan memastikan kepatuhan mutlak pada ADR sebelum integrasi Backend.

## 🚫 Out of Scope
Sprint Refactor ini **TIDAK BOLEH**:
- Menambah fitur baru.
- Mengubah desain UI.
- Mengubah alur bisnis.
- Mengganti struktur *Clean Architecture*.
- Menambahkan *package* baru.
- Mengimplementasikan Riverpod.
- Menghubungkan Supabase.
- Mengimplementasikan AI.
- Mengubah navigasi aplikasi.

---

## 📋 Matriks Eksekusi File

| File Target | AppAvatar | Formatter | Theme | Mock Data | TODO Standard | Online Only | Status |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `dashboard_page.dart` | ✅ | ✅ | ✅ | ✅ | ✅ | - | [ ] |
| `wallet_page.dart` | - | ✅ | ✅ | ✅ | - | - | [ ] |
| `wallet_card.dart` | - | ✅ | ✅ | - | - | - | [ ] |
| `transaction_page.dart` | - | ✅ | ✅ | - | - | - | [ ] |
| `scanner_result_form.dart` | - | ✅ | ✅ | ✅ | - | - | [ ] |
| `profile_page.dart` | ✅ | - | ✅ | - | - | ✅ | [ ] |
| `premium_paywall_banner.dart` | - | - | ✅ | - | - | - | [ ] |
| `kpr_result_card.dart` | - | ✅ | ✅ | - | - | - | [ ] |
| `auth_pages` & `onboarding` | - | - | ✅ | - | ✅ | - | [ ] |

---

## ⚙️ Execution Workflow
Untuk setiap file, eksekusi wajib mengikuti urutan berikut:
1. **Refactor:** Eksekusi perubahan sesuai matriks.
2. **flutter analyze:** Pastikan *zero issue* dan *zero warning*.
3. **dart format:** Rapikan struktur kode.
4. **Self Review:** Pastikan UI tidak berubah secara visual di emulator.
5. **Architecture Review:** Validasi silang oleh ChatGPT/Gemini.
6. **Checklist ✓:** Tandai selesai pada matriks.
7. **Commit Git:** Kunci perubahan ke repositori.

## 💬 Commit Convention
Gunakan format terstandardisasi berikut agar histori Git bersih dan mudah di-*rollback*:
- `refactor(dashboard): standardize avatar and formatter`
- `refactor(wallet): isolate mock data`
- `refactor(scanner): remove local formatter`
- `refactor(profile): comply with ADR online-only`

---

## 🚪 Sprint Refactor Exit Criteria (Gate)
- [ ] Tidak ada `CircleAvatar`, `SvgPicture`, atau `Image` langsung untuk avatar user.
- [ ] Tidak ada formatter Rupiah manual lokal (`Rp $...`).
- [ ] Tidak ada *hardcoded color* (`Colors.green`, `Colors.grey`, dll).
- [ ] Tidak ada inisialisasi *mock data* di dalam fungsi `build()`.
- [ ] Semua `TODO` menggunakan standar format: `// TODO(Fase 3):`.
- [ ] Tidak ada fitur bertentangan dengan ADR (*Online-Only*).
- [ ] Lulus `flutter analyze` tanpa warning.
- [ ] UI visual identik sebelum dan sesudah refactor.

---

## 🏁 Deklarasi Penutup
Sprint Refactor dinyatakan selesai apabila seluruh *Exit Criteria* terpenuhi. 

Setelah Sprint Refactor selesai, seluruh pengembangan berikutnya wajib mengikuti `ENGINEERING_STANDARD.md` dan seluruh perubahan fondasi harus melalui ADR baru.

**Tahap berikutnya:** Fase 3A — Complete UI.