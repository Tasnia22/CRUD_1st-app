<<<<<<< HEAD
# crud_apppractice1

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
=======
# 📱 Contact Management App (Flutter)

A modern, responsive, and full-featured **Contact Management Application** built with Flutter and SQLite local database. This app enables users to easily create, view, update, search, and delete contacts with persistent offline storage.

---

## 🌟 Key Features

- 🗄️ **Local Database Storage (SQLite / `sqflite`)**: All contacts are saved directly on the device and remain persistent across app restarts.
- ➕ **Create Contact**: Add new contacts with details including **ID, Full Name, Phone Number, Email, and Address**.
- 📋 **Read & Display**: View total contacts and favorites count in a summary header, and browse contacts in a clean list view.
- ✏️ **Update Contact**: Edit existing contact details with pre-filled forms.
- 🗑️ **Delete Contact**: Remove contacts with confirmation dialogs.
- 🔍 **Real-Time Search**: Search contacts instantly by name, phone number, or email.
- ⭐ **Favorites System**: Toggle contacts as favorite with visual feedback.

---

## 🏗️ Project Architecture & File Structure

```
lib/
├── models/
│   └── contact.dart            # Contact data model & SQLite serialization
├── services/
│   └── database_helper.dart    # SQLite local database service (sqflite)
├── controllers/
│   └── contact_controller.dart # Business logic & state management
├── screens/
│   └── add_edit_contact_page.dart # Add / Edit contact form screen
├── homepage.dart               # Main UI screen (List, Search, Summary Cards)
└── main.dart                   # Application entry point
```

---

## 🛠️ Tech Stack & Dependencies

- **Framework:** [Flutter](https://flutter.dev/) (Dart)
- **Local Database:** [`sqflite`](https://pub.dev/packages/sqflite) & [`path`](https://pub.dev/packages/path)
- **UI Toolkit:** Material Design 3 (Material 3 styling with custom purple theme)

---

## 💻 How CRUD Operations Work in this App

| Operation | Screen / Component | Description |
| :--- | :--- | :--- |
| **Create (C)** | `add_edit_contact_page.dart` | Opens when tapping the **(+) FAB**. Inserts a new record into `contacts.db`. |
| **Read (R)** | `homepage.dart` | Queries SQLite DB via `DatabaseHelper` and renders contacts in a dynamic `ListView`. |
| **Update (U)** | `add_edit_contact_page.dart` | Triggered from the 3-dot popup menu. Updates the record in SQLite. |
| **Delete (D)** | `homepage.dart` | Triggered from the 3-dot popup menu. Removes record from SQLite DB. |

---



## 🎨 Screenshots & UI Design

- **Home Screen:** Summary Stat Cards (Total Contacts, Favorites), Search Bar, and Contact List.
- **Add / Edit Screen:** Clean form with input validation for ID, Name, Phone, Email, and Address.
- **SQLite Persistence:** All saved contacts persist safely across application restarts.


<img width="206" height="389" alt="image" src="https://github.com/user-attachments/assets/4fb26b54-1e83-4a8c-876a-0d66418f9c3b" />

>>>>>>> 60ea09ad9d160f75cec72b129171d05eb10be1be
