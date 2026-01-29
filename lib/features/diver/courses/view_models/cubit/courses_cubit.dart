import 'package:bloc/bloc.dart';
import 'package:dive_connect/core/network/supabase/database/get_data.dart';
import 'package:dive_connect/features/diver/courses/models/course_model.dart';
import 'package:meta/meta.dart';
part 'courses_state.dart';

class CoursesCubit extends Cubit<CoursesState> {
  CoursesCubit() : super(CoursesInitial()){
    getAllCourses();
  }
  // var
  List<CourseModel> courses = [];
  List<CourseModel> filteredCourses = [];
  // functions
  getAllCourses() async {
    try {
      emit(GetCoursesLoading());
      final fetchedCourses = await getData(tableName: "courses");
      courses = fetchedCourses
          .map((courseMap) => CourseModel.fromMap(courseMap))
          .toList();
      filteredCourses = courses;
      emit(GetCoursesSuccess());
    } catch (e) {
      emit(GetCoursesFailure(errorMessage: e.toString()));
    }
  }
  // --search courses
  searchByCourseName({required String query}) {
    if (query.isEmpty) {
      filteredCourses = courses;
    } else {
      filteredCourses = courses
          .where((course) =>
              course.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    emit(GetCoursesSuccess());
  }
}
