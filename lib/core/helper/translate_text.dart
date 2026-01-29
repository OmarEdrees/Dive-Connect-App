import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:dive_connect/core/helper/translation_services.dart';

Stream<String?> translateText(String text) async* {
  yield "Loading..."; // أول قيمة
  final translated = await getIt<TranslationService>().translate(text);
  yield translated;
}
