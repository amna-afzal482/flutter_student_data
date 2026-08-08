import 'package:flutter/material.dart';
import 'package:flutter_student_data/models/settings_model.dart';
import 'package:flutter_student_data/screens/favourite_subjects_screen.dart';
import 'package:flutter_student_data/screens/languague_screen.dart';
import 'package:flutter_student_data/screens/profile_screen.dart';
import 'package:flutter_student_data/screens/theme_screen.dart';

final List<SettingsModel> accountList = [
  SettingsModel(
    title: "Profile",
    subtitle: "Edit your personal information",
    icon: Icons.person_outline,
    color: Colors.deepPurple,
    screen: const ProfileScreen(),
  ),
];

final List<SettingsModel> preferenceList = [
  SettingsModel(
    title: "Theme",
    subtitle: "Light, Dark & System",
    icon: Icons.palette_outlined,
    color: Colors.orange,
    screen: const ThemeScreen(),
  ),

  SettingsModel(
    title: "Language",
    subtitle: "English, Urdu & Italian",
    icon: Icons.language,
    color: Colors.green,
    screen: const LanguageScreen(),
  ),

  SettingsModel(
    title: "Notifications",
    subtitle: "Manage notification settings",
    icon: Icons.notifications_none,
    color: Colors.blue,
    screen: const SizedBox(),
  ),
];

final List<SettingsModel> studyList = [
  SettingsModel(
    title: "Favourite Subjects",
    subtitle: "Your saved subjects",
    icon: Icons.favorite_border,
    color: Colors.red,
    screen: const FavouriteSubjectScreen(),
  ),

  SettingsModel(
    title: "Notes",
    subtitle: "Study notes & reminders",
    icon: Icons.note_alt_outlined,
    color: Colors.teal,
    screen: const SizedBox(),
  ),
];

final List<SettingsModel> supportList = [
  SettingsModel(
    title: "About App",
    subtitle: "Version & information",
    icon: Icons.info_outline,
    color: Colors.indigo,
    screen: const SizedBox(),
  ),

  SettingsModel(
    title: "Privacy Policy",
    subtitle: "Read our privacy policy",
    icon: Icons.privacy_tip_outlined,
    color: Colors.purple,
    screen: const SizedBox(),
  ),

  SettingsModel(
    title: "Help & Support",
    subtitle: "Contact us",
    icon: Icons.support_agent,
    color: Colors.cyan,
    screen: const SizedBox(),
  ),

  SettingsModel(
    title: "Rate App",
    subtitle: "Share your feedback",
    icon: Icons.star_border,
    color: Colors.amber,
    screen: const SizedBox(),
  ),
];
