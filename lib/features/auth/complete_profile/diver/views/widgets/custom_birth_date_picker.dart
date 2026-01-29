import 'package:birth_picker/birth_picker.dart';
import 'package:dive_connect/core/components/custom_text_form_field_title.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:flutter/material.dart';

class CustomDatePicker extends StatelessWidget {
  const CustomDatePicker({
    super.key,
    this.title = "Date of Birth (Optional)",
    this.onChanged,
  });
  final String title;
  final Function(DateTime?)? onChanged;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomTextFormFieldTitle(
          title: title,
        ),
        BirthPicker(
          padding: EdgeInsets.symmetric(
            horizontal: context.screenWidth * 0.02,
            vertical: context.screenHeight * 0.003,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade300),
          ),
          onChanged: onChanged,
        ),
      ],
    );
  }
}
