import 'package:dive_connect/core/components/custom_icon_button.dart';
import 'package:dive_connect/core/components/custom_text_form_field.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class SendMessage extends StatelessWidget {
  const SendMessage({
    super.key,
    required this.onPressed,
    required this.controller,
  });
  final Function()? onPressed;
  final TextEditingController controller;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            margin: EdgeInsets.symmetric(
                horizontal: SizeConfig.width * 0.02,
                vertical: SizeConfig.height * 0.01),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white),
              borderRadius: BorderRadius.circular(24),
            ),
            child: CustomTextFormField(
              fillColor: Colors.black12,
              controller: controller,
              hintText: LocaleKeys.tourist_EnterYourMessage.tr(),
              suffixIcon: SizedBox(
                height: SizeConfig.height * 0.04,
                width: SizeConfig.width * 0.1,
                child: CustomIconButton(
                  icon: Icons.send,
                  iconColor: Colors.white,
                  onPressed: onPressed,
                ),
              ),
            ),
          ),
        ),
        CustomIconButton(
            icon: Icons.mic_none_rounded,
            iconColor: Colors.white,
            onPressed: () {
              // showToast("Comming soon");
            })
      ],
    );
  }
}
