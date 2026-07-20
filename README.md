<div align="center">

<img src="assets/images/logos/logo_finansia.svg" alt="Finansia Logo" width="120"/>

# Finansia

### Smart Personal Finance Management App

Kelola keuangan lebih cerdas, cepat, aman, dan realtime.

![Flutter](https://img.shields.io/badge/Flutter-3.x-blue?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.x-blue?logo=dart)
![Supabase](https://img.shields.io/badge/Supabase-Backend-green?logo=supabase)
![Material3](https://img.shields.io/badge/Material-3-success)
![License](https://img.shields.io/badge/License-Private-red)

</div>

---

# 📱 About

**Finansia** adalah aplikasi manajemen keuangan pribadi berbasis **Flutter** yang dirancang untuk membantu pengguna mencatat, mengelola, menganalisis, dan merencanakan keuangan dengan mudah.

Aplikasi ini menggunakan arsitektur **Feature First + Clean Architecture** dengan backend **Supabase** dan pendekatan **Hybrid AI** untuk fitur OCR serta Voice Transaction.

---

# ✨ Features

## Authentication

- Splash Screen
- Onboarding
- Login Email
- Login Google
- Register
- Forgot Password
- PIN Security
- Biometric Authentication

---

## Dashboard

- Net Worth
- Balance Card
- Quick Action
- Financial Chart
- Recent Transaction
- Promotional Banner

---

## Wallet

- Cash
- Bank
- E-Wallet
- Shared Wallet

---

## Transaction

- Income
- Expense
- Transfer
- Attachment
- Search
- Filter

---

## Hybrid AI

- OCR Receipt Scanner
- Voice Transaction
- AI Draft Review

---

## Planning

- Budget Planning
- Saving Goals

---

## Debt

- Debt
- Receivable
- Installment Tracker

---

## Profile

- Analytics
- Settings
- Export
- Finansia Pro

---

# 🚀 Technology Stack

- Flutter
- Dart
- Riverpod
- GoRouter
- Supabase
- PostgreSQL
- Google ML Kit
- OpenAI API
- Firebase Cloud Messaging
- Google AdMob
- Google Play Billing

---

# 📂 Project Structure

```text
lib/
│
├── app/
├── core/
├── shared/
└── features/
    ├── auth/
    ├── dashboard/
    ├── wallet/
    ├── transaction/
    ├── ai/
    ├── debt/
    ├── planning/
    └── profile/
```

---

# 🎨 Design

- Material Design 3
- Poppins Font
- Light Theme
- Dark Theme
- Responsive Layout

---

# 🤖 Hybrid AI

Finansia menggunakan pendekatan **Hybrid AI**.

Alur kerja AI:

```
Camera / Voice
        │
        ▼
Google ML Kit / Speech Recognition
        │
        ▼
Flutter Processing
        │
        ▼
OpenAI
        │
        ▼
JSON Transaction Draft
        │
        ▼
User Review
        │
        ▼
Save
```

AI hanya digunakan untuk:

- OCR Receipt
- Voice Transaction

---

# ☁ Backend

Backend menggunakan **Supabase**.

Service yang digunakan:

- Authentication
- PostgreSQL Database
- Storage
- Realtime

---

# 📦 Dependencies

Beberapa dependency utama:

- flutter_riverpod
- go_router
- supabase_flutter
- flutter_svg
- fl_chart
- lottie
- speech_to_text
- google_mlkit_text_recognition
- shared_preferences
- flutter_secure_storage
- google_mobile_ads
- in_app_purchase

---

# 🔒 Security

- JWT Authentication
- Row Level Security (RLS)
- PIN Lock
- Biometric
- HTTPS Only

---

# 📱 Platform

Supported Platform

- ✅ Android

Planned Platform

- ❌ iOS
- ❌ Web
- ❌ Desktop

---

# 📖 Documentation

Project documentation tersedia pada folder:

```
docs/
```

Berisi:

- Master Document
- Roadmap
- Changelog

---

# 🚧 Project Status

Current Version

```
v1.0
```

Status

```
Under Development
```

---

# 👨‍💻 Developer

**Finansia Labs**

---

# 📄 License

Private Project

Copyright © Finansia Labs.
All Rights Reserved.

---

<div align="center">

Made with ❤️ using Flutter

**Developed by Finansia Labs**

</div>
