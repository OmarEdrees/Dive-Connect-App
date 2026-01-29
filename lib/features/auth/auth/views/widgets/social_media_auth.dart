import 'package:dive_connect/core/utilies/assets/images/app_images.dart';
import 'package:dive_connect/features/auth/auth/views/widgets/social_media_image_button.dart';
import 'package:flutter/material.dart';

class SocialMediaAuth extends StatelessWidget {
  const SocialMediaAuth({
    super.key,
    this.googleOnTap,
  });
  final Function()? googleOnTap;
  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: MediaQuery.sizeOf(context).width * 0.1,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SocialMediaImageButton(
          onTap: googleOnTap,
          image: AppImages.googleImage,
        ),
        SocialMediaImageButton(
          onTap: googleOnTap,
          image: AppImages.appleImage,
        ),
        SocialMediaImageButton(
          onTap: googleOnTap,
          image: AppImages.facebookImage,
        ),
      ],
    );
  }
}
