import 'package:dive_connect/core/components/custom_phone_number_form_field.dart';
import 'package:dive_connect/core/components/custom_text_form_field_title.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class PhoneNumber extends StatelessWidget {
  const PhoneNumber({
    super.key,
    required this.controller,
  });
  final TextEditingController controller;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomTextFormFieldTitle(
          title: LocaleKeys.auth_PhoneNumber.tr(),
        ),
        CustomPhoneNumerTextFormField(
          controller: controller,
        ),
      ],
    );
  }
}
