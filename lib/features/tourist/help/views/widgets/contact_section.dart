import 'package:dive_connect/core/constants/app_constants.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(LocaleKeys.contact_us.tr(), style: AppTextStyles.title20WhiteW500),
        SizedBox(height: SizeConfig.height * 0.015),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: AppConstants.contacts.map((contact) {
            return GestureDetector(
              onTap: contact.onTap,
              child: Column(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.white.withOpacity(0.2),
                    radius: SizeConfig.width * 0.09,
                    child: FaIcon(
                      contact.icon,
                      color: Colors.white,
                      size: SizeConfig.width * 0.08,
                    ),
                  ),
                  SizedBox(height: SizeConfig.height * 0.008),
                  Text(
                    contact.label,
                    style: AppTextStyles.title16White500,
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
