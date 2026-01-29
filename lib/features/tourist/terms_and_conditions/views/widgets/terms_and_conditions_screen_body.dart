import 'package:dive_connect/core/utilies/assets/lotties/app_lotties.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/auth/select_role/views/widgets/custom_app_bar.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/custom_background.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:lottie/lottie.dart';

class TermsAndConditionsScreenBody extends StatelessWidget {
  const TermsAndConditionsScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomBackground(
      child: Padding(
        padding: EdgeInsets.all(SizeConfig.width * 0.05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomAppBar(title: LocaleKeys.terms_conditions.tr()),
            SizedBox(height: SizeConfig.height * 0.02),
            Lottie.asset(AppLotties.termsAndConditionsLottie,
                height: SizeConfig.height * 0.3, width: SizeConfig.width),
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  _termsText,
                  style: AppTextStyles.title18White,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String _termsText = '''
${LocaleKeys.terms_conditions_intro.tr()}

1. **${LocaleKeys.terms_conditions_use_of_services.tr().split(': ')[0]}**
   ${LocaleKeys.terms_conditions_use_of_services.tr().split(': ')[1]}

2. **${LocaleKeys.terms_conditions_user_responsibilities.tr().split(': ')[0]}**
   ${LocaleKeys.terms_conditions_user_responsibilities.tr().split(': ')[1]}

3. **${LocaleKeys.terms_conditions_prohibited_activities.tr().split(': ')[0]}**
   ${LocaleKeys.terms_conditions_prohibited_activities.tr().split(': ')[1]}

4. **${LocaleKeys.terms_conditions_intellectual_property.tr().split(': ')[0]}**
   ${LocaleKeys.terms_conditions_intellectual_property.tr().split(': ')[1]}

5. **${LocaleKeys.terms_conditions_limitation_of_liability.tr().split(': ')[0]}**
   ${LocaleKeys.terms_conditions_limitation_of_liability.tr().split(': ')[1]}

6. **${LocaleKeys.terms_conditions_changes_to_terms.tr().split(': ')[0]}**
   ${LocaleKeys.terms_conditions_changes_to_terms.tr().split(': ')[1]}

7. **${LocaleKeys.terms_conditions_contact.tr().split(': ')[0]}**
   ${LocaleKeys.terms_conditions_contact.tr().split(': ')[1]}

${LocaleKeys.terms_conditions_closing.tr()}
''';
