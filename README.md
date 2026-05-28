# BookHive 📚

A Flutter-based Library Management System for managing book inventory, user authentication, book issuing/returns, and tracking fines.

## Table of Contents
- [Project Description](#project-description)
- [Key Features](#key-features)
- [Tech Stack](#tech-stack)
- [Quick Start](#quick-start)
- [Project Structure](#project-structure)
- [Getting Help](#getting-help)

## Project Description

BookHive is a comprehensive library management application built with Flutter. It provides a seamless experience for both students and administrators to manage library operations efficiently, including book inventory, user authentication, book issuing/returns, and fine tracking.

## Key Features

✅ **User Authentication**
- User Login & Sign Up functionality
- Secure credential management

✅ **Book Management**
- Add and manage books in the library
- Edit book details
- Delete books from inventory

✅ **Book Scanning**
- QR code/barcode scanning for quick book identification
- Streamlined book issuance process

✅ **User Dashboards**
- Student Dashboard - View issued books and fine status
- Admin Dashboard - Manage library operations

✅ **Book Operations**
- Issue books to students
- Track book returns
- Monitor book availability

✅ **Fine Tracking**
- Automatic fine calculation
- View fine status
- Fine management

✅ **Additional Features**
- Search functionality
- Profile management
- Settings screen
- Multi-platform support

## Tech Stack

| Component | Technology |
|-----------|-----------|
| **Framework** | Flutter |
| **Language** | Dart |
| **Platforms** | Android, iOS, Web, Windows, Linux |

## Quick Start

### Prerequisites
- Flutter SDK installed ([Install Flutter](https://docs.flutter.dev/get-started/install))
- Git installed
- Android Studio / Xcode (for native development)

### Installation Steps

```bash
# 1. Clone the repository
git clone https://github.com/shreya-192/BookHive.git

# 2. Navigate to project directory
cd bookhiv

# 3. Install dependencies
flutter pub get

# 4. Run the application
flutter run
```

### Running on Specific Platforms

```bash
# Android
flutter run -d android

# iOS
flutter run -d ios

# Web
flutter run -d chrome

# Windows
flutter run -d windows

# Linux
flutter run -d linux
```

## Project Structure

```
lib/
├── main.dart                      # Application entry point
├── screens/                       # UI Screens
│   ├── login_screen.dart
│   ├── sign_up_screen.dart
│   ├── home_screen.dart
│   ├── student_dashboard_screen.dart
│   ├── admin_dashboard_screen.dart
│   ├── book_management_screen.dart
│   ├── add_new_book_screen.dart
│   ├── book_details_screen.dart
│   ├── scanner_screen.dart
│   ├── search_screen.dart
│   ├── my_books_screen.dart
│   ├── fine_status_screen.dart
│   ├── profile_screen.dart
│   ├── edit_profile_screen.dart
│   └── settings_screen.dart
├── services/                      # Business Logic & API Integration
│   └── library_service.dart
├── widgets/                       # Reusable UI Components
│   └── issue_book_dialog.dart
└── utils/                         # Utilities & Helpers
    └── app_colors.dart
```

## Getting Help

For help and support, refer to:
- [Flutter Documentation](https://docs.flutter.dev/)
- [Dart Documentation](https://dart.dev/guides)
- [Flutter Cookbook](https://docs.flutter.dev/cookbook)

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Author

**Shreya Patel**  
GitHub: [@shreya-192](https://github.com/shreya-192)

---

Made with ❤️ using Flutter
