import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class OrWithDivider extends StatelessWidget {
  const OrWithDivider({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
            child: Divider(
          color: Colors.white,
          thickness: 2,
        )),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            LocaleKeys.or.tr(),
            style: AppTextStyles.title16WhiteColorW400,
          ),
        ),
        Expanded(
            child: Divider(
          color: Colors.white,
          thickness: 2,
        )),
      ],
    );
  }
}
