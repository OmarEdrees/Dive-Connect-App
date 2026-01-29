import 'package:dive_connect/core/components/custom_text_form_field_title.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:flutter/material.dart';

class CustomRadioButtonWithTitle extends StatelessWidget {
  const CustomRadioButtonWithTitle({
    super.key,
    required this.divingOptions,
    required this.selectedDivingType,
    required this.title, this.onChanged,
  });
  final Function(String?)? onChanged;
  final List<String> divingOptions;
  final String? selectedDivingType;
  final String title;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomTextFormFieldTitle(
          title: title,
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: context.screenWidth * 0.02),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Wrap(
            runSpacing: -10,
            children: divingOptions
                .map(
                  (option) => Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Radio<String>(
                        value: option,
                        groupValue: selectedDivingType,
                        onChanged: onChanged,
                        activeColor: Colors.blue,
                      ),
                      Text(
                        option,
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }
}
