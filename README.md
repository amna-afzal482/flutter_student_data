# 📚 Flutter Student Data App

A simple and modern **Student Data Management App** built with Flutter.

The app allows students to manage their profile, notes, favourite subjects, app theme, and other personal settings with local data storage.

## 🎥 App Demo

[![Watch App Demo](https://github.com/user-attachments/assets/bd6e68d1-83d3-4c6b-b5b3-cbcbaec6ffe3)](https://github.com/user-attachments/assets/bd6e68d1-83d3-4c6b-b5b3-cbcbaec6ffe3)

> ▶️ Click the preview above to watch the app demonstration.

## ✨ Features

- 🔐 Login & Signup
- 👤 Student Profile
- ✏️ Edit & Update Profile
- 📝 Notes Management
- ⭐ Favourite Subjects
- 🔍 Search Subjects
- 🌙 Light & Dark Theme
- 🌐 Language Selection
- 🚪 Logout
- 💾 Local Data Storage
- 📱 Clean & Responsive UI
- 🧭 Bottom Navigation
- 🏠 Student Dashboard

## 🛠️ Technologies Used

- **Flutter**
- **Dart**
- **Hive**
- **SharedPreferences**
- **Material UI**

## 💾 Local Storage

The app uses different local storage solutions depending on the type of data:

### SharedPreferences

Used for small data such as:

- User information
- Login status
- Remember Me
- Theme settings
- Language settings

### Hive

Used for larger structured data such as:

- Student Notes
- Note objects
- Offline note storage

## 📱 Main Screens

- Splash Screen
- Login Screen
- Signup Screen
- Home Dashboard
- Notes Screen
- Favourite Subjects
- Settings Screen
- Profile Screen
- Theme Screen
- Language Screen

## 🏗️ Architecture

The project is organized into separate folders for better maintainability:

```text
lib/
├── custom_widgets/
├── data/
├── favourite_widgets/
├── language_widgets/
├── models/
├── screens/
├── services/
├── setting_widgets/
├── theme_widgets/
└── validations/
