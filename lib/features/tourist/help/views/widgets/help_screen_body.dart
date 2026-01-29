import 'package:dive_connect/core/utilies/assets/lotties/app_lotties.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/features/tourist/help/views/widgets/contact_section.dart';
import 'package:dive_connect/features/tourist/help/views/widgets/f_a_q_scetion.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/custom_background.dart';
import 'package:dive_connect/features/tourist/settings/views/widgets/settings_screen_app_bar.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:lottie/lottie.dart';

class HelpScreenBody extends StatelessWidget {
  const HelpScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomBackground(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.width * 0.03,
          vertical: SizeConfig.height * 0.01,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomAppBar(title:LocaleKeys.help_support.tr()),
            Expanded(child: Center(child: Lottie.asset(AppLotties.helpLottie,fit: BoxFit.fill))),
            Expanded(child: FAQSection()),
            SizedBox(height: SizeConfig.height * 0.02),
            ContactSection(),
          ],
        ),
      ),
    );
  }
}
