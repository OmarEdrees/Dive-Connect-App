import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:dive_connect/core/helper/translation_services.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class TranslateTextWidget extends StatelessWidget {
  const TranslateTextWidget({
    super.key,
    required this.text,
    this.style,
    this.maxLines,
    this.textAlign,
  });

  final String text;
  final TextStyle? style;
  final int? maxLines;
  final TextAlign? textAlign;
  @override
  Widget build(BuildContext context) {
    final translationService = getIt<TranslationService>();
    return FutureBuilder<String>(
      future: translationService.translate(text),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Text('Loading...', style: style ?? AppTextStyles.title16White);
        } else if (snapshot.hasError) {
          return Text(text, style: style ?? AppTextStyles.title16White);
        } else {
          return Text(
            snapshot.data ?? text,
            style: style ?? AppTextStyles.title16White,
            maxLines: maxLines,
            overflow: TextOverflow.ellipsis,
            textAlign: textAlign,
          );
        }
      },
    );
  }
}
