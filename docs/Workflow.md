# WORKFLOW - Alur Kerja Eksekusi

Dokumen ini menjadi alur kerja resmi pengembangan aplikasi Finansia.

Seluruh proses pengembangan wajib mengikuti urutan berikut.

---

# 1. Requirement

Client memberikan requirement atau modul yang akan dikerjakan.

Developer tidak boleh langsung melakukan coding.

---

# 2. Requirement Review

Developer melakukan analisis terhadap requirement.

Meliputi:

- Business Rule
- Master Document
- Roadmap
- Dependency
- Architecture

Developer dapat memberikan rekomendasi apabila diperlukan.

---

# 3. Client Approval

Client menyetujui requirement yang akan dikerjakan.

Setelah tahap ini requirement dianggap LOCKED.

---

# 4. Folder Mapping

Developer menampilkan struktur folder yang akan digunakan.

Apabila terdapat perubahan struktur wajib memperoleh persetujuan Client.

---

# 5. Asset Checklist

Developer memberikan daftar asset yang dibutuhkan.

---

# 6. Asset Verification

Client mengirim asset.

Developer melakukan pengecekan:

- Format
- Resolusi
- Nama File
- Folder
- Konsistensi

Apabila sesuai maka siap coding.

---

# 7. Start Coding

Coding hanya dimulai setelah Client memberikan perintah:

"Mulai Coding"

---

# 8. Self Testing

Developer melakukan:

- flutter analyze
- dart format
- Build Test

Memastikan tidak terdapat error.

---

# 9. Code Review

Seluruh implementasi wajib direview.

Review meliputi:

- Architecture
- Performance
- Security
- Riverpod
- Material 3
- Dependency
- Business Rule
- Master Document

Status:

- Approved
- Approved with Suggestion
- Need Revision

---

# 10. Bug Fix

Developer memperbaiki seluruh bug atau hasil review.

---

# 11. Client Review

Client melakukan pengecekan.

Apabila disetujui maka Module dinyatakan selesai.

---

# 12. Git Commit

Developer melakukan:

- git status
- git add .
- git commit

---

# 13. Git Push

Developer melakukan:

git push origin main

Repository GitHub menjadi sumber source code utama.

---

# 14. Update Dokumentasi

Developer memperbarui:

- ROADMAP.md
- Master Document (jika diperlukan)
- CHANGELOG.md (jika ada)

---

# 15. Next Module

Developer kembali ke tahap Requirement untuk modul berikutnya.

---

# Workflow Kolaborasi AI

Apabila proyek menggunakan lebih dari satu AI, maka alur kerja menjadi:

Client
↓
Requirement
↓
Gemini AI
(Code Generation)
↓
ChatGPT
(Code Review & Architecture Review)
↓
Revision (Jika Diperlukan)
↓
Client Approval
↓
Git Commit
↓
Git Push
↓
Update Documentation
↓
Next Module

---

# Status

🔒 LOCKED