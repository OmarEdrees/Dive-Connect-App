import 'package:flutter/material.dart';

class OptionItemModel {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  OptionItemModel({
    required this.title,
    required this.icon,
    required this.onTap,
  });
}
