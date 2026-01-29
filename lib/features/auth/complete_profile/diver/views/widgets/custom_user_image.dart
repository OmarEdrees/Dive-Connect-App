import 'dart:io';
import 'package:dive_connect/core/components/custom_icon_button.dart';
import 'package:dive_connect/core/utilies/assets/images/app_images.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:flutter/material.dart';

class CustomUserImage extends StatelessWidget {
  const CustomUserImage({
    super.key,
    this.onPressed, this.imageFile,
  });
  final Function()? onPressed;
  final File? imageFile;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          CircleAvatar(
            backgroundImage:imageFile != null ? FileImage(File(imageFile!.path)) : AssetImage(AppImages.touristImage),
            radius: context.screenWidth * 0.15,
          ),
          Positioned(
            width: context.screenWidth * 0.10,
            right: -context.screenWidth * 0.03,
            bottom: -context.screenWidth * 0.03,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.primaryColor,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.grey.shade300, width: 2),
              ),
              child: Center(
                child: CustomIconButton(
                  size: context.screenWidth * 0.055,
                  icon: Icons.edit_square,
                  iconColor: Colors.white,
                  onPressed: onPressed,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
