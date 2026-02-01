import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class GlassTextField extends StatelessWidget {
  final String? label, hint;
  final IconData? icon;
  final int maxLines;
  final TextInputType? keyboardType;
  final TextEditingController? controller;
  final bool? enableValidation;
  final Function(String)? onChanged;
  const GlassTextField({
    super.key,
    this.label,
    this.hint,
    this.icon,
    this.maxLines = 1,
    this.keyboardType,
    this.controller,
    this.onChanged,
    this.enableValidation = true,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: enableValidation!
          ? (value) {
              if (value == null || value.isEmpty) {
                return '${LocaleKeys.diver_Please.tr()} $label';
              }
              return null;
            }
          : null,
      onChanged: onChanged,
      style: AppTextStyles.title16White70,
      maxLines: maxLines,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        labelStyle: AppTextStyles.title14White70,
        hintStyle: AppTextStyles.title14White54,
        prefixIcon:
            Icon(icon, color: Colors.white, size: SizeConfig.height * 0.03),
        filled: true,
        fillColor: AppColors.glassBg,
        contentPadding: EdgeInsets.symmetric(
          horizontal: SizeConfig.width * 0.055,
          vertical: SizeConfig.height * 0.023,
        ),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none),
        enabledBorder: buildBorder(color: AppColors.glassBorder),
        focusedBorder: buildBorder(color: Colors.white, width: 2),
      ),
    );
  }

  OutlineInputBorder buildBorder({required Color color, double width = 1}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: BorderSide(color: color, width: width),
    );
  }
}
