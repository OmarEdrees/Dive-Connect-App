import 'dart:io';
import 'package:dive_connect/core/components/custom_icon_button.dart';
import 'package:dive_connect/core/components/custom_text_form_field_title.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:flutter/material.dart';

class UploadImage extends StatelessWidget {
  const UploadImage({
    super.key,
    required this.title,
    this.file,
    this.onTap,
  });
  final String title;
  final File? file;
  final Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomTextFormFieldTitle(title: title),
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: double.infinity,
            height: context.screenHeight * 0.08,
            padding: EdgeInsets.symmetric(
                horizontal: context.screenWidth * 0.03,
                vertical: context.screenHeight * 0.01),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: file != null
                ? Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                          width: context.screenWidth * 0.75,
                          child: Text(
                            file!.path.split('/').last,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          )),
                      CustomIconButton(
                        icon: Icons.upload,
                        onPressed: onTap,
                        size: context.screenWidth * 0.08,
                      )
                    ],
                  )
                : CustomIconButton(icon: Icons.add),
          ),
        ),
      ],
    );
  }
}
