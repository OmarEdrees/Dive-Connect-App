import 'dart:developer';

import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/features/diver/courses/view_models/cubit/courses_cubit.dart';
import 'package:dive_connect/features/diver/courses/views/widgets/courses_grid_view.dart';
import 'package:dive_connect/features/diver/courses/views/widgets/custom_header.dart';
import 'package:dive_connect/features/diver/courses/views/widgets/glass_text_field.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/custom_background.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CoursesScreenBody extends StatelessWidget {
  const CoursesScreenBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomBackground(
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.width * 0.03,
            vertical: SizeConfig.height * 0.01,
          ),
          child: Column(
            children: [
              CustomHeader(title: LocaleKeys.diver_Courses.tr()),
              SizedBox(height: SizeConfig.height * 0.02),
              SearchAndFilterCourses(),
              SizedBox(height: SizeConfig.height * 0.01),
              CoursesListView(),
              SizedBox(height: SizeConfig.height * 0.08),
            ],
          ),
        ),
      ),
    );
  }
}

class SearchAndFilterCourses extends StatelessWidget {
  const SearchAndFilterCourses({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: GlassTextField(
            hint: LocaleKeys.diver_SearchCourses.tr(),
            icon: CupertinoIcons.search,
            onChanged: (value) {
              log(value);
              context.read<CoursesCubit>().searchByCourseName(query: value);
            },
          ),
        ),
        SizedBox(width: SizeConfig.width * 0.02),
        CustomIconButtonWithBorderRadius(
          icon: Icons.filter_list_rounded,
          onPressed: () {},
        ),
      ],
    );
  }
}

class CustomIconButtonWithBorderRadius extends StatelessWidget {
  const CustomIconButtonWithBorderRadius({
    super.key,
    required this.icon,
    this.onPressed,
    this.borderRadius = 18,
  });
  final double borderRadius;
  final IconData icon;
  final Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.width * 0.03,
          vertical: SizeConfig.height * 0.015,
        ),
        decoration: BoxDecoration(
          color: AppColors.glassBg,
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(
            color: AppColors.glassBorder.withOpacity(1),
          ),
          boxShadow: [
            BoxShadow(
              blurRadius: 10,
              spreadRadius: 0.5,
              offset: const Offset(0, 2),
              color: Colors.black.withOpacity(0.12),
            )
          ],
        ),
        child: Icon(
          Icons.filter_list_rounded,
          color: Colors.white,
        ),
      ),
    );
  }
}
