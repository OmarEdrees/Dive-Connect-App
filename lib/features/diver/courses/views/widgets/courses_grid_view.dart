import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/features/diver/courses/view_models/cubit/courses_cubit.dart';
import 'package:dive_connect/features/diver/courses/views/widgets/course_card.dart';
import 'package:dive_connect/features/diver/tourist_requests/views/widgets/custom_failure_message.dart';
import 'package:dive_connect/features/diver/tourist_requests/views/widgets/loading_lottie.dart';
import 'package:dive_connect/features/diver/tourist_requests/views/widgets/no_data_lottie.dart';
import 'package:dive_connect/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// ------------------- COURSE CARD -------------------
class DivingCourseCard extends StatelessWidget {
  final String title;
  final String description;
  final int lessonsCount;
  final String difficulty;
  final String category;
  final String imageUrl;

  const DivingCourseCard({
    super.key,
    required this.title,
    required this.description,
    required this.lessonsCount,
    required this.difficulty,
    required this.category,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
          horizontal: SizeConfig.width * 0.01,
          vertical: SizeConfig.height * 0.008),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.88),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.shade300.withOpacity(0.35),
            blurRadius: 18,
            spreadRadius: 2,
            offset: const Offset(0, 8),
          )
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Column(
          children: [
            SizedBox(
              height: SizeConfig.height * 0.25,
              width: double.infinity,
              child: Image.network(imageUrl, fit: BoxFit.cover),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                        fontSize: 20,
                        color: Color(0xff0788B8),
                        fontWeight: FontWeight.bold,
                      )),
                  const SizedBox(height: 5),
                  Text(description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 14,
                          color: Color.fromRGBO(56, 161, 184, 1))),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                            color: Colors.blue.shade100.withOpacity(0.5),
                            borderRadius: BorderRadius.circular(12)),
                        child: Text(
                          "${LocaleKeys.diver_Level.tr()}: $difficulty",
                          style: const TextStyle(
                              color: Color(0xff0788B8), fontSize: 12),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                            color: Colors.blue.shade100.withOpacity(0.5),
                            borderRadius: BorderRadius.circular(12)),
                        child: Text(
                          "${LocaleKeys.diver_Category.tr()}: $category",
                          style: const TextStyle(
                              color: Color(0xff0788B8), fontSize: 12),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                            color: const Color(0xff0788B8),
                            borderRadius: BorderRadius.circular(14)),
                        child: Text(LocaleKeys.diver_View.tr(),
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold)),
                      )
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

// ------------------- LIST VIEW WIDGET -------------------
class CoursesListView extends StatelessWidget {
  const CoursesListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: BlocBuilder<CoursesCubit, CoursesState>(
        builder: (context, state) {
          if (state is GetCoursesLoading) {
            return LoadingLottie();
          }
          if (state is GetCoursesFailure) {
            return CustomFailureMesage(errorMessage: state.errorMessage);
          }
          var courses = context.read<CoursesCubit>().filteredCourses;
          return RefreshIndicator(
            color: Colors.white,
            backgroundColor: AppColors.thirdColor,
            onRefresh: () => context.read<CoursesCubit>().getAllCourses(),
            child: courses.isEmpty
                ? const NoDataLottie()
                : ListView.builder(
                    padding: EdgeInsets.only(top: SizeConfig.height * 0.01),
                    itemCount: courses.length,
                    itemBuilder: (context, index) => CourseCard(
                      key: ValueKey(courses[index].id),
                      course: courses[index],
                    ),
                  ),
          );
        },
      ),
    );
  }
}
