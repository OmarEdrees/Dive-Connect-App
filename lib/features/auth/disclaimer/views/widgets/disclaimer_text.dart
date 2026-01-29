import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class DisclaimerText extends StatelessWidget {
  const DisclaimerText({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.width * 0.04,
        vertical: SizeConfig.height * 0.02,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Text(
        'Disclaimer\n\n'
        'DiveConnectNow is an independent digital platform designed to connect tourists with freelance diving professionals and certified dive centers.\n\n'
        'We do not operate as a dive center, nor are we affiliated with any specific diving company, including The Dive Connection or any similar entities.\n\n'
        'All diving services are provided directly by the listed professionals or centers, who are solely responsible for the quality and safety of their services.\n\n'
        'DiveConnectNow assumes no liability for service execution, equipment quality, or incidents arising during the diving activities.\n\n'
        'Use of this platform implies acceptance of these terms. We encourage users to verify the credentials of providers and exercise their own discretion when booking.',
        style: AppTextStyles.title16WhiteH16,
        textAlign: TextAlign.justify,
      ),
    );
  }
}
