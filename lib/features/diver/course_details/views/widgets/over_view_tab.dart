import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/features/diver/course_details/views/widgets/course_info_row.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class OverViewTab extends StatelessWidget {
  const OverViewTab({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        spacing: SizeConfig.height * 0.01,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CourseInfoRow(
            icon: Icons.timer,
            title: LocaleKeys.diver_Hours.tr(),
            value: "23",
          ),
          CourseInfoRow(
            icon: Icons.numbers,
            title: LocaleKeys.diver_Divers.tr(),
            value: "55",
          ),
          CourseInfoRow(
            icon: Icons.person,
            title: LocaleKeys.diver_Instructors.tr(),
            value: "10",
          ),
          CourseInfoRow(
            icon: Icons.note,
            title: LocaleKeys.diver_LecturersInAcademy.tr(),
            value: "10",
          ),
          CourseInfoRow(
            icon: Icons.person,
            title: LocaleKeys.diver_Sections.tr(),
            value: "5",
          ),
        ],
      ),
    );
  }
}
