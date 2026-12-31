import 'package:flutter/material.dart';

class CultureCategory {
  final String id;
  final String title;
  final String subtitle;
  final String description;
  final IconData icon;
  final Color accentColor;
  final String imageLabel;

  const CultureCategory({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.icon,
    required this.accentColor,
    required this.imageLabel,
  });
}
