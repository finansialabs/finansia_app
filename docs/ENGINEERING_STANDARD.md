# ENGINEERING_STANDARD.md

> **Finansia Engineering Standard**
>
> Version : **1.0 (LOCKED)**
> Status : ✅ ACTIVE
> Last Updated : Documentation Sprint
> Scope : Seluruh Project Finansia
>
> Dokumen ini mendefinisikan standar engineering yang wajib dipatuhi selama proses pengembangan aplikasi Finansia. Seluruh implementasi harus mengikuti standar ini kecuali terdapat Architecture Decision Record (ADR) yang secara resmi mengubah aturan.

---

# 1. Engineering Philosophy

Finansia dibangun dengan filosofi:

- Maintainability lebih penting daripada shortcut.
- Scalability lebih penting daripada optimisasi prematur.
- Clean Architecture adalah fondasi utama.
- Business Logic lebih penting daripada UI.
- AI membantu pengguna, bukan menggantikan aturan bisnis.
- Kode harus mudah dipahami oleh developer lain.
- Setiap keputusan engineering harus memberikan manfaat jangka panjang.

---

# 2. Architecture Standard

Project wajib menggunakan:

- Clean Architecture
- Feature First Architecture
- Layer Separation

Struktur utama:

Feature

Presentation

Domain

Data

Shared

Core

Tidak diperbolehkan mencampurkan Business Logic ke Presentation.

---

# 3. Clean Architecture Rules

Dependency hanya boleh mengarah ke dalam.

Presentation
↓
Domain
↓
Data

Tidak diperbolehkan:

Presentation → Data secara langsung.

---

# 4. Feature First Standard

Setiap fitur wajib berada pada folder feature masing-masing.

Contoh:

lib/features/wallet/

lib/features/transaction/

lib/features/profile/

lib/features/planning/

Tidak boleh membuat folder "pages" global.

---

# 5. SOLID Principle

Seluruh implementasi wajib mengikuti:

- Single Responsibility
- Open Closed
- Liskov
- Interface Segregation
- Dependency Inversion

---

# 6. DRY Principle

Tidak boleh terjadi duplicate business logic.

Jika logic dipakai minimal dua modul maka wajib dipindahkan menjadi Shared Component atau Utility.

---

# 7. KISS Principle

Pilih solusi paling sederhana.

Hindari over engineering.

---

# 8. YAGNI Principle

Jangan membuat fitur yang belum dibutuhkan.

Future proof diperbolehkan.

Future implementation tidak diperbolehkan.

---

# 9. Shared Component Policy

Widget hanya boleh menjadi Shared apabila:

- dipakai minimal dua feature
- memiliki peluang tinggi dipakai kembali
- mengurangi technical debt

Contoh:

AppAvatar

PrimaryButton

CurrencyFormatter

AppDialog

---

# 10. Theme Standard

Seluruh warna harus berasal dari:

AppColors

Tidak diperbolehkan hardcode warna.

Contoh:

❌ Colors.green

✅ AppColors.primary

---

# 11. Typography Standard

Seluruh typography berasal dari Theme.

Tidak diperbolehkan mengatur font secara acak.

---

# 12. Spacing Standard

Gunakan spacing yang konsisten.

8

12

16

20

24

32

40

48

---

# 13. Radius Standard

Radius mengikuti Design System.

Tidak menggunakan angka acak.

---

# 14. Icon Standard

Menggunakan Material 3 Icons.

Asset icon hanya digunakan bila Material Icons tidak tersedia.

---

# 15. Asset Standard

Asset harus:

SVG → icon

PNG → image

WEBP → illustration

Tidak mengubah PNG menjadi SVG.

---

# 16. Avatar Standard

Seluruh avatar menggunakan:

AppAvatar

Tidak boleh menggunakan CircleAvatar langsung.

Prioritas:

Photo URL

↓

Gender

↓

Default Avatar

---

# 17. Currency Standard

Seluruh format mata uang menggunakan:

CurrencyFormatter

Tidak boleh membuat formatter baru di widget.

---

# 18. Date Standard

Seluruh format tanggal menggunakan Shared Formatter.

---

# 19. Navigation Standard

Seluruh navigasi berada pada Presentation Layer.

Business Layer tidak mengetahui Navigator.

---

# 20. Async Standard

Seluruh async wajib memperhatikan mounted context.

Tidak boleh menggunakan BuildContext setelah dispose.

---

# 21. Error Handling

Gunakan Result Pattern.

Jangan melempar Exception langsung ke UI.

---

# 22. State Management

State Management resmi:

Riverpod

Seluruh state wajib melalui Provider.

---

# 23. Repository Pattern

Presentation

↓

UseCase

↓

Repository

↓

Datasource

↓

Supabase

Tidak boleh memanggil Supabase langsung dari UI.

---

# 24. Model Standard

Gunakan:

DTO

Entity

Mapper

Jangan menggunakan JSON langsung pada UI.

---

# 25. AI Standard

AI hanya digunakan untuk:

OCR

Voice

Insight

Recommendation

Forecast

Financial Health

Budget Suggestion

AI tidak menjadi sumber kebenaran.

Business Rule tetap berasal dari aplikasi.

---

# 26. Security Standard

PIN

Biometric

JWT

Encryption

Secure Storage

Audit Log

Session Validation

---

# 27. Performance Standard

Gunakan:

const

Lazy Loading

Pagination

Memoization bila diperlukan

Hindari rebuild tidak perlu.

---

# 28. Logging Standard

Debug menggunakan logger.

Tidak boleh menggunakan print().

---

# 29. TODO Standard

Gunakan format:

TODO(Fase 3):

TODO(Module 8):

TODO(Security):

---

# 30. Documentation Standard

Public Method wajib memiliki DartDoc.

Private method tidak wajib.

---

# 31. Testing Standard

Prioritas:

Unit Test

Widget Test

Integration Test

Business Logic wajib memiliki Unit Test.

---

# 32. Dependency Injection Standard

Seluruh dependency wajib berasal dari Dependency Injection.

Tidak boleh membuat object secara langsung di Presentation Layer.

---

# 33. Git Standard

Branch:

feature/

bugfix/

hotfix/

release/

docs/

refactor/

Commit mengikuti Conventional Commit.

feat:

fix:

docs:

refactor:

style:

perf:

test:

chore:

---

# 34. API Standard

Seluruh akses backend melalui:

Repository

↓

Datasource

↓

Supabase

Tidak boleh:

Widget

↓

Supabase

---

# 35. File Naming Standard

File

snake_case

Class

PascalCase

Enum

PascalCase

Variable

camelCase

Method

camelCase

Constant

camelCase

---

# 36. Import Standard

Urutan import:

Dart

Flutter

Package

Core

Shared

Feature

---

# 37. Comment Standard

Komentar menjelaskan alasan.

Bukan menjelaskan kode.

Contoh:

❌ increment counter

✅ menggunakan cache agar query database tidak berulang

---

# 38. Deprecation Standard

Seluruh project menggunakan Flutter Stable API.

Tidak boleh menggunakan API Deprecated.

Contoh:

❌ withOpacity()

✅ withValues()

---

# 39. Refactoring Policy

Refactor hanya dilakukan apabila:

- Mengurangi Technical Debt.
- Digunakan minimal dua modul.
- Mencegah refactor besar di masa depan.
- Meningkatkan maintainability.
- Tidak mengubah behaviour aplikasi.

Selain kondisi tersebut, refactor tidak direkomendasikan.

---

# 40. Review Checklist

Sebelum Merge:

☐ Analyzer tanpa warning

☐ Formatter sudah dijalankan

☐ Tidak ada duplicate logic

☐ Tidak ada hardcode color

☐ Tidak ada deprecated API

☐ Mengikuti Clean Architecture

☐ Mengikuti Feature First

☐ Mengikuti Design System

☐ Mengikuti SOP

☐ Mengikuti Workflow

---

# 41. Definition of Done

Sebuah module dianggap selesai apabila:

✓ UI selesai

✓ Responsive

✓ Analyzer bersih

✓ Tidak ada warning

✓ Tidak ada duplicate logic

✓ Menggunakan Shared Component bila diperlukan

✓ Mengikuti Clean Architecture

✓ Mengikuti Design System

✓ Lulus Code Review

✓ Lulus Self Testing

✓ Siap memasuki fase berikutnya

---

# LOCK POLICY

Dokumen ini bersifat:

🔒 LOCKED

Perubahan hanya diperbolehkan apabila:

- terdapat perubahan arsitektur besar,
- perubahan teknologi inti,
- atau Architecture Decision Record (ADR) yang telah disetujui.

Perubahan kecil tidak diperbolehkan mengubah standar ini.

END OF DOCUMENT