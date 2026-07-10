# ARCHITECTURE_DECISION_RECORD.md

> **Finansia Architecture Decision Record (ADR)**
>
> Version : **1.0 (LOCKED)**
> Status : ✅ ACTIVE
> Last Updated : Documentation Sprint
> Scope : Seluruh Project Finansia
>
> Dokumen ini menjadi sumber resmi seluruh keputusan arsitektur proyek Finansia.
> ADR tidak digunakan untuk mencatat progress pekerjaan, bug, atau changelog.
> ADR hanya digunakan untuk mendokumentasikan keputusan arsitektur yang berdampak jangka panjang.

---

# PURPOSE

ROADMAP menjelaskan **kapan** sesuatu dikerjakan.

MASTER_DOCUMENT menjelaskan **apa** yang dibangun.

WORKFLOW menjelaskan **alur pengerjaan**.

SOP menjelaskan **aturan operasional**.

ENGINEERING_STANDARD menjelaskan **bagaimana cara menulis kode**.

ADR menjelaskan:

> **Mengapa keputusan tersebut dipilih.**

Apabila di masa depan terdapat usulan perubahan arsitektur, developer wajib memeriksa ADR terlebih dahulu.

---

# ADR TEMPLATE

Seluruh keputusan baru wajib menggunakan format berikut.

## ADR-XXX

Status

Context

Decision

Alternatives Considered

Consequences

Reasoning

---

# DECISION STATUS

Status yang diperbolehkan:

- Proposed
- Accepted
- Deprecated
- Superseded

---

# ADR-001

## Clean Architecture

Status

Accepted

### Context

Finansia dirancang sebagai aplikasi yang akan terus berkembang hingga memiliki puluhan modul dan integrasi AI.

### Decision

Menggunakan Clean Architecture.

Presentation

↓

Domain

↓

Data

### Alternatives

- MVC
- MVVM

### Consequences

+ Maintainability tinggi
+ Business Logic terpisah
+ Mudah di-test

- Jumlah file lebih banyak

### Reasoning

Biaya maintenance jangka panjang jauh lebih rendah dibanding arsitektur sederhana.

---

# ADR-002

## Feature First Architecture

Status

Accepted

### Decision

Seluruh modul dipisahkan berdasarkan feature.

Contoh:

features/

wallet/

transaction/

planning/

profile/

scanner/

### Reasoning

Mengurangi coupling antar modul dan mempermudah scaling tim developer.

---

# ADR-003

## Backend Platform

Status

Accepted

### Decision

Supabase menjadi backend resmi.

### Alternatives

Firebase

Appwrite

PocketBase

### Reasoning

- PostgreSQL
- Open Source
- SQL Native
- Auth
- Storage
- Edge Function
- RLS

Sesuai kebutuhan Finansia.

---

# ADR-004

## State Management

Status

Accepted

### Decision

Menggunakan Riverpod.

### Alternatives

Provider

Bloc

GetX

MobX

### Reasoning

Riverpod memiliki dependency graph yang jelas, mudah di-test, dan cocok dengan Clean Architecture.

---

# ADR-005

## Cloud First Architecture

Status

Accepted

### Decision

Finansia menggunakan Cloud First Architecture.

Semua data berada pada Supabase.

### Consequences

Tidak menyediakan mode offline penuh.

---

# ADR-006

## Offline Mode

Status

Accepted

### Decision

Offline Mode tidak menjadi bagian MVP.

### Reasoning

Menghindari:

- conflict synchronization
- duplicate transaction
- merge complexity

Offline support dapat dipertimbangkan pada roadmap masa depan.

---

# ADR-007

## Backup Policy

Status

Accepted

### Decision

Tidak menyediakan fitur Backup Manual.

### Reasoning

Supabase merupakan Single Source of Truth.

Backup database menjadi tanggung jawab backend.

User cukup melakukan login kembali.

---

# ADR-008

## Authentication

Status

Accepted

### Decision

Menggunakan:

- Email
- Password
- PIN
- Biometric
- JWT Session

### Reasoning

Memberikan keseimbangan antara keamanan dan kemudahan penggunaan.

---

# ADR-009

## Security Layer

Status

Accepted

### Decision

Security terdiri dari:

- Secure Storage
- PIN
- Biometric
- Session Validation
- Audit Log
- Encryption

---

# ADR-010

## AI Architecture

Status

Accepted

### Decision

AI bukan sumber kebenaran.

Business Rule tetap berasal dari aplikasi.

AI hanya membantu menghasilkan insight.

### Reasoning

Menghindari keputusan finansial yang sepenuhnya bergantung pada model AI.

---

# ADR-011

## AI Monetization

Status

Accepted

### Decision

Menggunakan Hybrid AI.

### Free

- Daily AI Quota
- AI Lite
- OCR terbatas

### Premium

- Unlimited AI
- OCR penuh
- Voice Transaction
- AI Forecast
- AI Financial Health
- AI Recommendation
- AI Budget
- AI Goal

### Reasoning

Mengontrol biaya token sekaligus memberikan nilai tambah bagi pelanggan premium.

---

# ADR-012

## Complete UI First

Status

Accepted

### Decision

Seluruh layar aplikasi diselesaikan sebelum implementasi backend.

### Reasoning

- Backend fokus pada data
- Tidak terjadi context switching
- Demo aplikasi dapat dilakukan lebih awal
- Meminimalkan revisi UI

---

# ADR-013

## Sprint Refactor

Status

Accepted

### Decision

Sebelum memasuki Backend dilakukan satu Sprint Refactor.

Scope:

- Shared Widget
- Shared Formatter
- Theme
- Mock Data
- TODO
- Reusable Component

### Reasoning

Technical debt paling murah diselesaikan sebelum state management masuk.

---

# ADR-014

## Shared Component Policy

Status

Accepted

### Decision

Component hanya menjadi Shared apabila:

- digunakan minimal dua modul
- benar-benar reusable
- mengurangi technical debt

### Reasoning

Menghindari Shared Folder menjadi tempat pembuangan widget.

---

# ADR-015

## AppAvatar

Status

Accepted

### Decision

Seluruh avatar menggunakan AppAvatar.

Prioritas:

Photo URL

↓

Gender

↓

Default Avatar

### Reasoning

Menghindari refactor besar ketika integrasi Supabase dimulai.

---

# ADR-016

## Formatter Policy

Status

Accepted

### Decision

Formatter berada pada Shared Utility.

Contoh:

CurrencyFormatter

DateFormatter

NumberFormatter

### Reasoning

Menghindari duplicate logic.

---

# ADR-017

## Theme Policy

Status

Accepted

### Decision

Seluruh warna berasal dari AppColors.

Tidak diperbolehkan hardcode warna.

---

# ADR-018

## Asset Policy

Status

Accepted

### Decision

SVG digunakan untuk:

- icon
- avatar

PNG digunakan untuk:

- illustration
- photo

Tidak mengubah PNG menjadi SVG.

---

# ADR-019

## AI Safety

Status

Accepted

### Decision

AI tidak boleh:

- menghapus transaksi
- mengubah transaksi
- melakukan aksi finansial

tanpa konfirmasi pengguna.

---

# ADR-020

## Future Expansion

Status

Accepted

### Roadmap berikutnya dapat mencakup:

- Investment
- Open Banking
- AI Coach
- Multi Currency
- Multi Language
- Web Dashboard
- Family Finance
- Business Finance

Tanpa mengubah arsitektur utama.

---

# ADR-021

## Documentation Standard

Status

Accepted

Dokumen resmi Finansia:

Core Documents

- ROADMAP.md
- MASTER_DOCUMENT.md
- SOP.md
- WORKFLOW.md

Engineering Documents

- ENGINEERING_STANDARD.md
- ARCHITECTURE_DECISION_RECORD.md
- AI_COLLABORATION_PROTOCOL.md

Semua keputusan harus konsisten terhadap ketujuh dokumen tersebut.

---

# ADR-022

## Refactoring Policy

Status

Accepted

Refactor hanya dilakukan apabila memenuhi minimal salah satu kondisi berikut:

- Mengurangi Technical Debt.
- Digunakan minimal dua modul.
- Mencegah refactor besar di masa depan.
- Meningkatkan maintainability.
- Tidak mengubah perilaku aplikasi.

Selain kondisi tersebut, refactor tidak direkomendasikan.

---

# ADR-023

## Definition of Done

Status

Accepted

Sebuah modul dinyatakan selesai apabila:

✓ UI selesai

✓ Responsive

✓ Analyzer bersih

✓ Tidak ada warning

✓ Mengikuti Clean Architecture

✓ Mengikuti Design System

✓ Mengikuti SOP

✓ Mengikuti Workflow

✓ Mengikuti Engineering Standard

✓ Lulus Code Review

✓ Lulus Self Testing

---

# DOCUMENT RELATIONSHIP

ROADMAP
↓
WORKFLOW
↓
SOP
↓
MASTER_DOCUMENT
↓
ENGINEERING_STANDARD
↓
ARCHITECTURE_DECISION_RECORD
↓
IMPLEMENTATION

---

# LOCK POLICY

Dokumen ini bersifat LOCKED.

Perubahan hanya diperbolehkan apabila terdapat keputusan arsitektur baru yang telah disetujui.

Dokumen ini tidak digunakan sebagai:

- changelog
- progress tracker
- bug tracker
- task list

Seluruh perubahan implementasi harus tetap mengacu pada keputusan yang telah ditetapkan dalam ADR.

END OF DOCUMENT