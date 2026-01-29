import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/auth/forget_password/views/widgets/custom_gradient_body.dart';
import 'package:dive_connect/features/auth/select_role/views/widgets/custom_app_bar.dart';
import 'package:dive_connect/features/auth/forget_password/views/widgets/send_reset_password_to_email.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class ForgetPasswordScreenBody extends StatelessWidget {
  const ForgetPasswordScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomGradientBody(
      child: Column(
        children: [
          CustomAppBar(
            title: LocaleKeys.forget_password.tr(),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.width * 0.05,
                ),
                child: Column(
                  children: [
                    Text(
                      "We will send you an email to reset your password",
                      style: AppTextStyles.title16White,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: SizeConfig.height * 0.2),
                    SendResetPasswordToEmail(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
