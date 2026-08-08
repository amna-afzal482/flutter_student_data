import 'package:flutter/material.dart';

class SettingsModel {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final Widget screen;

  SettingsModel({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.screen,
  });
}
