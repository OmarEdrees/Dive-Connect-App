import 'package:dive_connect/core/constants/app_constants.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class FAQSection extends StatelessWidget {
  const FAQSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.only(bottom: SizeConfig.height * 0.02),
      itemCount:AppConstants. faqs.length,
      itemBuilder: (context, index) {
        final item = AppConstants.faqs[index];
        return Container(
          margin: EdgeInsets.only(bottom: SizeConfig.height * 0.015),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.12),
            borderRadius: BorderRadius.circular(SizeConfig.width * 0.03),
          ),
          child: ExpansionTile(
            iconColor: Colors.white,
            tilePadding: EdgeInsets.symmetric(
              horizontal: SizeConfig.width * 0.04,
              vertical: SizeConfig.height * 0.005,
            ),
            collapsedIconColor: Colors.white,
            title: Text(
              item.question,
              style: AppTextStyles.title18WhiteBold
            ),
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.width * 0.04,
                  vertical: SizeConfig.height * 0.01,
                ),
                child: Text(
                  item.answer,
                  style: AppTextStyles.title16White70
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
