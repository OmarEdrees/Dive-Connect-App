import 'package:flutter/material.dart';

class NavBarItemModel {
  final IconData icon;
  final String label;
  final int index;
  final bool? isSelected;
  final Function(int)? onTap;

  NavBarItemModel({
    required this.icon,
    required this.label,
    required this.index,
    this.isSelected,
    this.onTap,
  });
  copyWith({
    IconData? icon,
    String? label,
    int? index,
    bool? isSelected,
    void Function(int)? onTap,
  }) {
    return NavBarItemModel(
      icon: icon ?? this.icon,
      label: label ?? this.label,
      index: index ?? this.index,
      isSelected: isSelected ?? this.isSelected,
      onTap: onTap ?? this.onTap,
    );
  }
}
