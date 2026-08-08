# 📚 Flutter Student Data App

A simple and modern **Student Data Management App** built with Flutter.

The app allows students to manage their profile, notes, favourite subjects, app theme, and other personal settings with local data storage.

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
## 🎥 App Demo

[![Flutter Student Data App Demo](assets/app_preview.png)](YOUR_VIDEO_LINK)
