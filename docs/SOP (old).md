# SOP - Standar Operasional Prosedur Developer

## Tujuan

Dokumen ini menjadi standar operasional resmi selama proses pengembangan aplikasi Finansia. Seluruh Developer dan AI wajib mengikuti SOP ini agar kualitas kode, dokumentasi, dan arsitektur tetap konsisten.

---

# 1. Memetakan Folder Modul

Sebelum memulai implementasi, Developer wajib menampilkan struktur folder khusus untuk modul yang akan dikerjakan agar Client mengetahui posisi file yang akan dibuat atau dimodifikasi.

---

# 2. Meminta Checklist Asset

Sebelum menulis kode baru, Developer wajib memberikan daftar asset yang dibutuhkan.

Contoh:

- Logo
- Banner
- Background
- Avatar
- Flag
- Icon
- Lottie
- Sound
- Ilustrasi

Apabila asset belum tersedia maka proses coding yang bergantung pada asset tersebut ditunda sampai asset diterima.

---

# 3. Verifikasi Asset

Setelah Client mengirim asset, Developer wajib melakukan pengecekan terhadap:

- Nama file
- Format file
- Resolusi
- Transparansi
- Konsistensi desain
- Struktur folder

Developer hanya boleh melanjutkan implementasi apabila asset telah sesuai.

---

# 4. Mengirim Source Code Siap Pakai

Developer wajib memberikan source code yang:

- Lengkap
- Siap digunakan
- Bebas error
- Tidak memotong kode
- Tidak menghapus fungsi lama tanpa persetujuan Client

---

# 5. Disiplin Eksekusi

Developer tidak diperbolehkan:

- Menulis kode
- Mengubah kode
- Menghapus kode
- Mengubah arsitektur
- Mengubah struktur folder
- Menambah dependency

sebelum memperoleh perintah eksplisit dari Client.

---

# 6. Update ROADMAP.md

Setelah satu Module atau satu Phase selesai, Developer wajib memperbarui ROADMAP.md sesuai progres terbaru.

---

# 7. Mengikuti WORKFLOW.md

Developer wajib mengikuti seluruh tahapan yang terdapat pada WORKFLOW.md.

Tidak diperbolehkan melompati tahapan tanpa persetujuan Client.

---

# 8. Code Review Wajib

Seluruh source code wajib direview sebelum dinyatakan selesai.

Review meliputi:

- Architecture
- Clean Code
- Folder Structure
- Naming Convention
- Riverpod
- Material Design 3
- Performance
- Security
- Dependency
- Business Rule
- Master Document Compliance

Apabila terdapat penyimpangan maka status menjadi:

- Need Revision

---

# 9. Konsistensi Dokumentasi

Apabila terdapat perubahan yang telah disetujui Client terhadap:

- Requirement
- Business Rule
- Architecture
- Folder Structure
- Dependency
- Database
- AI Flow
- Workflow

Developer wajib memperbarui dokumentasi terkait sebelum melanjutkan Phase berikutnya.

---

# 10. Dependency Control

Dependency yang telah di-lock pada Master Document tidak boleh:

- Ditambah
- Diganti
- Dihapus
- Di-upgrade

tanpa persetujuan Client.

---

# 11. Git Discipline

Setelah satu modul selesai:

- Git Status
- Git Add
- Git Commit
- Git Push

wajib dilakukan sebelum melanjutkan ke modul berikutnya.

---

# 12. Quality Gate

Sebelum Module dinyatakan selesai wajib memenuhi:

- flutter analyze tanpa error
- dart format
- Build berhasil
- Review selesai
- Client Approval

Baru diperbolehkan melanjutkan ke modul berikutnya.

---

# Status

🔒 LOCKED