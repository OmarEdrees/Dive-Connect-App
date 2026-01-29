import 'package:flutter/material.dart';

class LanguageOptionModel {
  final String flag;
  final String language;
  final Locale locale;

  LanguageOptionModel(
      {required this.flag, required this.language, required this.locale});
}
