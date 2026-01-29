part of 'courses_cubit.dart';

@immutable
sealed class CoursesState {}

final class CoursesInitial extends CoursesState {}

final class GetCoursesLoading extends CoursesState {}

final class GetCoursesSuccess extends CoursesState {}

final class GetCoursesFailure extends CoursesState {
  final String errorMessage;
  GetCoursesFailure({required this.errorMessage});
}