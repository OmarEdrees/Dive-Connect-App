import 'package:dive_connect/core/utilies/assets/images/app_images.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/auth/select_role/views/widgets/custom_app_bar.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/custom_background.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';

class AboutScreenBody extends StatelessWidget {
  const AboutScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomBackground(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.width * 0.05,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CustomAppBar(title: LocaleKeys.about.tr()),
            SizedBox(height: SizeConfig.height * 0.02),
            Image.asset(
              AppImages.logo,
              height: SizeConfig.height * 0.25,
              fit: BoxFit.fill,
            ),
            SizedBox(height: SizeConfig.height * 0.03),
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  '${LocaleKeys.about_app_description_paragraph1.tr()}\n\n'
                  '${LocaleKeys.about_app_description_paragraph2.tr()}\n\n'
                  '${LocaleKeys.about_app_description_paragraph3.tr()}',
                  textAlign: TextAlign.center,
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