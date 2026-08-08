import 'package:flutter/material.dart';

class QuickAccessModel {
  final IconData icon;
  final Color color;
  final String name;
  final Widget screen;

  QuickAccessModel({
    required this.icon,
    required this.color,
    required this.name,
    required this.screen,
  });
}
