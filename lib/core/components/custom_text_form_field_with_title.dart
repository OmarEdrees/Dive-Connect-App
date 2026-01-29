import 'package:dive_connect/core/components/custom_icon_button.dart';
import 'package:dive_connect/core/components/custom_text_form_field_title.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class CustomTextFormFieldWithTitle extends StatefulWidget {
  const CustomTextFormFieldWithTitle({
    super.key,
    this.title,
    this.controller,
    this.hintText,
    this.textAlign = TextAlign.start,
    this.isPassword = false,
    this.isValodator = true, this.enable = true,
  });
  final String? title;
  final String? hintText;
  final TextAlign textAlign;
  final TextEditingController? controller;
  final bool isPassword;
  final bool enable;
  final bool isValodator;

  @override
  State<CustomTextFormFieldWithTitle> createState() =>
      _CustomTextFormFieldWithTitleState();
}

class _CustomTextFormFieldWithTitleState
    extends State<CustomTextFormFieldWithTitle> {
  bool isPassword = true;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        widget.title == null
            ? const SizedBox()
            : CustomTextFormFieldTitle(title: widget.title!),
        TextFormField(
          controller: widget.controller,
          validator: widget.isValodator
              ? (value) {
                  if (value == null || value.isEmpty) {
                    return 'This field is required';
                  }
                  return null;
                }
              : null,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          obscureText: widget.isPassword ? isPassword : false,
          decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(16),
                ),
                borderSide: BorderSide.none,
              ),
              contentPadding: EdgeInsets.symmetric(
                vertical: context.screenHeight * 0.015,
                horizontal: context.screenWidth * 0.05,
              ),
              enabled: widget.enable,
              hintText: widget.hintText,
              hintStyle: AppTextStyles.title16Grey,
              fillColor: Colors.white,
              filled: true,
              suffixIcon: widget.isPassword
                  ? CustomIconButton(
                      icon: isPassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      onPressed: () {
                        setState(() {
                          isPassword = !isPassword;
                        });
                      })
                  : null),
          textAlign: widget.textAlign,
        ),
      ],
    );
  }
}
