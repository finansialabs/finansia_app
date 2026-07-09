# ROADMAP - Project Roadmap & Status

**Fase 1: Inisialisasi & Fondasi**
* [x] 1. Membuat Project Flutter baru (`flutter create finansia_app`).
* [x] 2. Membangun struktur folder Clean Architecture dasar.
* [x] 3. Mengatur Environment Variables (`.env.development`, `.env.production`) dan dependensi utama (`pubspec.yaml`).
* [x] 4. Menerapkan Design System, Routing global, & Standar Lokalisasi (ARB).

**Fase 2: Pembuatan UI/UX (Slicing Frontend)**
* [x] 1. Modul 1: Splash & Onboarding.
* [x] 2. Modul 2: Authentication & Security (Login, Register, PIN, Biometric).
* [x] 3. Modul 3: Dashboard & Main Layout (Bottom Nav, 8 Aksi Cepat, Banner).
* [x] 4. Modul 4, 5 & 7: Manajemen Dompet, Transaksi (3-in-1 Form), KPR 240 Bulan.
* [ ] 5. Modul 6: UI Smart Bottom Sheet untuk AI Scanner.
* [ ] 6. Modul 8 & 9: UI Perencanaan, Target Tabungan, Profil (Paywall Pro, Ekspor Data).

**Fase 3: Integrasi Backend (Supabase) & Logika Sistem**
* [ ] 1. Menghubungkan ke basis data Supabase (Menggunakan Flavor Development).
* [ ] 2. Mengaktifkan Authentication (Email & Google).
* [ ] 3. Membuat logika CRUD (Transaksi dan Dompet).
* [ ] 4. Mengaktifkan fitur Real-time untuk Shared Wallet.

**Fase 4: Integrasi Fitur Canggih (Premium)**
* [ ] 1. Menyambungkan API AI (ML Kit / OpenAI) untuk OCR & Suara.
* [ ] 2. Google AdMob (Banner, Rewarded, Interstitial) untuk Freemium.
* [ ] 3. Push Notification (Firebase Cloud Messaging).

**Fase 5: Testing & Rilis**
* [ ] 1. Quality Assurance & Bug fixing.
* [ ] 2. Membangun Build menggunakan Flavor Production (APK/AAB).
* [ ] 3. Rilis ke Google Play Store.
