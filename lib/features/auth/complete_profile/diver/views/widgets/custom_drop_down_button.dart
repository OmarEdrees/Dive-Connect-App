import 'package:dive_connect/core/components/custom_text_form_field_title.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:flutter/material.dart';

class CustomDropDownButton extends StatelessWidget {
  const CustomDropDownButton({
    super.key,
    this.value,
    required this.title,
    required this.items,
    this.onChanged,
  });
  final String? value;
  final String title;
  final List<String> items;
  final Function(String?)? onChanged;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomTextFormFieldTitle(title: title),
        Container(
          padding: EdgeInsets.symmetric(horizontal: context.screenWidth * 0.03),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade400),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value ?? items.first,
              items: items
                  .map((value) => DropdownMenuItem(
                        value: value,
                        child: Text(value),
                      ))
                  .toList(),
              onChanged: onChanged,
              icon: Icon(
                Icons.arrow_drop_down,
                color: Colors.black,
                size: context.screenWidth * 0.08,
              ),
              dropdownColor: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}
