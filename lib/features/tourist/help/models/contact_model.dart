import 'package:flutter/cupertino.dart';

class ContactModel {
  final IconData icon;
  final String label;
  final Function() onTap;

  ContactModel({required this.icon, required this.label, required this.onTap});
}