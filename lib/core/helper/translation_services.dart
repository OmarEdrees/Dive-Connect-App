import 'package:dive_connect/app/my_app.dart';
import 'package:translator/translator.dart';
import 'package:easy_localization/easy_localization.dart';

class TranslationService {
  final GoogleTranslator _translator = GoogleTranslator();

  Future<String> translate(String text) async {
    final locale = navigatorKey.currentContext!.locale.languageCode;
    final translation = await _translator.translate(text, to: locale);
    return translation.text;
  }
}
