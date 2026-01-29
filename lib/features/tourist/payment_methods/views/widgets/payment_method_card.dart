import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class PaymentMethodCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imageUrl;

  const PaymentMethodCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.transparent,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.width * 0.04,
          vertical: SizeConfig.height * 0.02,
        ),
        child: Row(
          children: [
            Container(
              height: SizeConfig.height * 0.08,
              width: SizeConfig.height * 0.08,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.width * 0.02,
                  vertical: SizeConfig.height * 0.01,
                ),
                child: Image.network(imageUrl, fit: BoxFit.contain),
              ),
            ),
            SizedBox(width: SizeConfig.width * 0.04),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.title18WhiteBold,
                  ),
                  SizedBox(height: SizeConfig.height * 0.005),
                  Text(subtitle, style: AppTextStyles.title14White300),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios,
                color: Colors.grey[600], size: SizeConfig.width * 0.08),
          ],
        ),
      ),
    );
  }
}
