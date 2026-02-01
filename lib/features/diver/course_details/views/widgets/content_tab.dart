import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class ContentTab extends StatelessWidget {
  const ContentTab({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> courses = [
      {
        'title': 'Lecturers In Academy',
        'sections': [
          {'title': 'Introduction to Diving', 'duration': '1 hr'},
          {'title': 'Equipment Basics', 'duration': '1.5 hrs'},
          {'title': 'First Open Water Dive', 'duration': '2 hrs'},
        ],
      },
      {
        'title': 'Sections At Sea Instructors',
        'sections': [
          {'title': 'Deep Diving', 'duration': '2 hrs'},
          {'title': 'Navigation Skills', 'duration': '1.5 hrs'},
          {'title': 'Night Diving', 'duration': '2 hrs'},
        ],
      },
    ];

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.02),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              LocaleKeys.diver_CourseContent.tr(),
              style: AppTextStyles.title20WhiteColorW700,
            ),
            SizedBox(height: SizeConfig.height * 0.02),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: courses.length,
              itemBuilder: (context, index) {
                final course = courses[index];
                return Card(
                  margin: EdgeInsets.only(bottom: SizeConfig.height * 0.015),
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ExpansionTile(
                    title: Text(
                      course['title'],
                      style: AppTextStyles.title18BlackBold,
                    ),
                    childrenPadding: EdgeInsets.all(SizeConfig.width * 0.04),
                    children: (course['sections'] as List<Map<String, String>>)
                        .asMap()
                        .entries
                        .map(
                          (entry) => ListTile(
                            leading: CircleAvatar(
                              radius: 12,
                              backgroundColor: Colors.blue,
                              child: Text(
                                '${entry.key + 1}',
                                style: AppTextStyles.title12WhiteBold,
                              ),
                            ),
                            title: Text(
                              entry.value['title']!,
                              style: AppTextStyles.title16Black,
                            ),
                            trailing: Text(
                              entry.value['duration']!,
                              style: AppTextStyles.title14Grey,
                            ),
                          ),
                        )
                        .toList(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
