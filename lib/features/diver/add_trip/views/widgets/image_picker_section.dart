import 'dart:io';

import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class ImagePickerSection extends StatelessWidget {
  const ImagePickerSection({
    super.key,
    this.imagePath,
    this.onTap,
  });

  final File? imagePath;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.02),
      child: Card(
        elevation: 12,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          height: SizeConfig.height * 0.3,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: AppColors.thirdColor.withOpacity(0.8),
          ),
          child: Stack(
            children: [
              imagePath == null
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.add_a_photo_outlined,
                            color: Colors.white,
                            size: SizeConfig.width * 0.12,
                          ),
                          SizedBox(height: SizeConfig.height * 0.01),
                          Text(
                            LocaleKeys.diver_AddTripImage.tr(),
                            style: AppTextStyles.title20WhiteW500,
                          ),
                        ],
                      ),
                    )
                  : ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.file(
                        imagePath!,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                        errorBuilder: (context, error, stackTrace) => Center(
                          child: Icon(
                            Icons.error_outline,
                            color: Colors.red[400],
                            size: SizeConfig.width * 0.12,
                          ),
                        ),
                      ),
                    ),
              Positioned(
                bottom: SizeConfig.height * 0.02,
                right: SizeConfig.width * 0.03,
                child: FloatingActionButton(
                  backgroundColor: AppColors.thirdColor,
                  onPressed: onTap,
                  child: Icon(
                    imagePath == null ? Icons.add : Icons.edit,
                    color: Colors.white,
                    size: SizeConfig.width * 0.06,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
