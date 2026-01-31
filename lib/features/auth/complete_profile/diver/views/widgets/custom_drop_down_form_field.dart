import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/auth/complete_profile/diver/models/diver_model.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class CustomDropDownButtonFormField extends StatelessWidget {
  const CustomDropDownButtonFormField({
    super.key,
    required this.userRoles,
    this.controller,
    this.hintText,
    this.title,
    this.onSelectOtherTalent,
  });

  final List<DiverModel> userRoles;
  final TextEditingController? controller;
  final String? hintText;
  final String? title;
  final Function()? onSelectOtherTalent;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (title != null)
          Text(
            title!,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
        SizedBox(height: context.screenHeight * 0.003),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: LinearGradient(
              colors: [
                Colors.grey.shade300.withOpacity(0.8),
                Colors.grey.shade200.withOpacity(0.3),
              ],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
          ),
          child: StatefulBuilder(
            builder: (context, setState) {
              return DropdownButtonFormField<DiverModel>(
                isExpanded: true,
                items: userRoles
                    .map((e) => DropdownMenuItem(
                          value: e,
                          child: Text(
                            e.fullName,
                            style: const TextStyle(color: Colors.white),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ))
                    .toList(),
                onChanged: (value) {
                  if (controller != null) {
                    controller!.text = value!.userId;
                  }
                },
                selectedItemBuilder: (context) {
                  return userRoles.map((e) {
                    return Text(
                      e.fullName,
                      style: TextStyle(color: Colors.white),
                      overflow: TextOverflow.ellipsis,
                    );
                  }).toList();
                },
                iconEnabledColor: Colors.white,
                iconDisabledColor: Colors.white,
                dropdownColor: Colors.black87,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  hintText: hintText ?? LocaleKeys.auth_SelectYourRole.tr(),
                  hintStyle: AppTextStyles.title16White500,
                  filled: true,
                  fillColor: Colors.grey.withOpacity(0.2),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
