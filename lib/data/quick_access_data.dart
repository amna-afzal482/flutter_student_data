import 'package:flutter/material.dart';
import 'package:flutter_student_data/models/quick_access_model.dart';
import 'package:flutter_student_data/screens/favourite_subjects_screen.dart';
import 'package:flutter_student_data/screens/languague_screen.dart';
import 'package:flutter_student_data/screens/notes_screen.dart';
import 'package:flutter_student_data/screens/profile_screen.dart';
import 'package:flutter_student_data/screens/settings_screen.dart';
import 'package:flutter_student_data/screens/theme_screen.dart';

final List<QuickAccessModel> accessModel = [
  QuickAccessModel(
    icon: Icons.person,
    color: Colors.deepPurple,
    name: "Profile",
    screen: const ProfileScreen(),
  ),

  QuickAccessModel(
    icon: Icons.dark_mode_outlined,
    color: Colors.orange,
    name: "Theme",
    screen: const ThemeScreen(),
  ),

  QuickAccessModel(
    icon: Icons.language,
    color: Colors.teal,
    name: "Language",
    screen: const LanguageScreen(),
  ),

  QuickAccessModel(
    icon: Icons.favorite,
    color: Colors.red,
    name: "Favorites",
    screen: const FavouriteSubjectScreen(),
  ),

  QuickAccessModel(
    icon: Icons.note_alt_outlined,
    color: Colors.amber,
    name: "Notes",
    screen: const NotesScreen(),
  ),

  QuickAccessModel(
    icon: Icons.settings,
    color: Colors.indigo,
    name: "Settings",
    screen: const SettingsScreen(),
  ),
];
