import 'package:dive_connect/core/components/custom_text_form_field_with_title.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/custom_background.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: ChangePasswordScreenBody());
  }
}

class ChangePasswordScreenBody extends StatelessWidget {
  const ChangePasswordScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomBackground(
      child: Column(
        children: [
          CustomTextFormFieldWithTitle(
              title: LocaleKeys.tourist_OldPassword.tr()),
          SizedBox(height: SizeConfig.height * 0.02),
          Divider(thickness: 1, color: Colors.grey),
          SizedBox(height: SizeConfig.height * 0.02),
          CustomTextFormFieldWithTitle(
              title: LocaleKeys.tourist_NewPassword.tr()),
          SizedBox(height: SizeConfig.height * 0.005),
          CustomTextFormFieldWithTitle(
              title: LocaleKeys.tourist_ConfirmNew.tr()),
        ],
      ),
    );
  }
}
