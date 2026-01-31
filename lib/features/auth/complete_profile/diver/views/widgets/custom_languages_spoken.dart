import 'package:dive_connect/core/components/custom_text_form_field_title.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:multi_select_flutter/chip_display/multi_select_chip_display.dart';
import 'package:multi_select_flutter/dialog/multi_select_dialog_field.dart';
import 'package:multi_select_flutter/util/multi_select_item.dart';

class CustomLanguagesSpoken extends StatelessWidget {
  const CustomLanguagesSpoken({
    super.key,
    this.onSelectionChanged,
  });
  final Function(List<String>)? onSelectionChanged;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomTextFormFieldTitle(
          title: LocaleKeys.auth_LanguagesSpoken.tr(),
        ),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: MultiSelectDialogField<String>(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.transparent),
              borderRadius: BorderRadius.circular(16),
            ),
            items: [
              "English",
              "Spanish",
              "French",
              "German",
              "Italian",
              "Chinese",
              "Japanese",
              "Korean",
              "Russian",
              "Turkish",
              "Vietnamese"
            ]
                .map((language) => MultiSelectItem<String>(language, language))
                .toList(),
            title: Text(LocaleKeys.auth_SelectLanguages.tr()),
            selectedColor: Colors.blue,
            buttonText: Text(LocaleKeys.auth_ChooseLanguages.tr()),
            onConfirm: (values) {},
            onSelectionChanged: onSelectionChanged,
            chipDisplay: MultiSelectChipDisplay(
              chipColor: Colors.blue.shade100,
              textStyle: TextStyle(color: Colors.black),
            ),
          ),
        ),
      ],
    );
  }
}
