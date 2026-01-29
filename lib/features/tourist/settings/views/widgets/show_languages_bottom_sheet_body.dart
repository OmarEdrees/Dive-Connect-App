import 'package:dive_connect/core/constants/app_constants.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/tourist/settings/models/language_option_model.dart';
import 'package:dive_connect/features/tourist/settings/views/widgets/language_option.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class ShowLanguagesBottomSheetBody extends StatelessWidget {
  const ShowLanguagesBottomSheetBody({super.key});

  @override
  Widget build(BuildContext context) {
    final languages = AppConstants.languages;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.width * 0.03,
        vertical: SizeConfig.height * 0.01,
      ),
      child: ListView.separated(
        shrinkWrap: true,
        itemCount: languages.length + 1,
        separatorBuilder: (_, __) => SizedBox(height: SizeConfig.height * 0.01),
        itemBuilder: (_, index) {
          if (index == 0) {
            return Text(
              LocaleKeys.choose_language.tr(),
              style: AppTextStyles.title18WhiteBold,
            );
          }
          final lang = languages[index - 1];
          return LanguageOption(
            languageOptionModel: LanguageOptionModel(
                flag: lang.flag, language: lang.language, locale: lang.locale),
          );
        },
      ),
    );
  }
}
