import 'package:dive_connect/core/utilies/assets/images/app_images.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/auth/select_role/views/widgets/custom_app_bar.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/custom_background.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';

class PrivacyPolicyScreenBody extends StatelessWidget {
  const PrivacyPolicyScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomBackground(
      child: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage(AppImages.logo),
              fit: BoxFit.fitWidth,
              opacity: 0.3),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.width * 0.06,
            vertical: SizeConfig.height * 0.02,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomAppBar(
                title: LocaleKeys.privacy_policy.tr(),
              ),
              SizedBox(height: SizeConfig.height * 0.02),
              SizedBox(height: SizeConfig.height * 0.03),
              Expanded(
                child: SingleChildScrollView(
                  child: Text(
                    '''
${LocaleKeys.privacy_policy_intro.tr()}

1. **${LocaleKeys.privacy_policy_information_collection.tr().split(': ')[0]}**
   ${LocaleKeys.privacy_policy_information_collection.tr().split(': ')[1]}

2. **${LocaleKeys.privacy_policy_usage_of_data.tr().split(': ')[0]}**
   ${LocaleKeys.privacy_policy_usage_of_data.tr().split(': ')[1]}

3. **${LocaleKeys.privacy_policy_security.tr().split(': ')[0]}**
   ${LocaleKeys.privacy_policy_security.tr().split(': ')[1]}

4. **${LocaleKeys.privacy_policy_your_rights.tr().split(': ')[0]}**
   ${LocaleKeys.privacy_policy_your_rights.tr().split(': ')[1]}

${LocaleKeys.privacy_policy_agreement.tr()}
''',
                    style: AppTextStyles.title18White,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
