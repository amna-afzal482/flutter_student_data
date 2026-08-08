import 'package:flutter/material.dart';

class SubjectModel {
  final String subjectName;
  final String teacherName;
  final double progress;
  final IconData icon;
  final Color color;
  bool isFavourite;

  SubjectModel({
    required this.subjectName,
    required this.teacherName,
    required this.progress,
    required this.icon,
    required this.color,
    this.isFavourite = true,
  });
}
