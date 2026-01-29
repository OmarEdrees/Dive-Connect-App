import 'package:dive_connect/core/cache/cache_helper.dart';
import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'user_data_state.dart';

class UserRoleCubit extends Cubit<UserRoleState> {
  UserRoleCubit() : super(UserRoleInitial());
  int? userRole;
  selectUserRole({required int index}) {
    if (index == 1) {
      userRole = 1;
      emit(SelectUserDiver());
    } else if (index == 2) {
      userRole = 2;
      emit(SelectUserTourist());
    }
  }

  onNext() async {
    if (userRole != null) {
      await getIt<CacheHelper>().saveData(
          key: 'userRole', value: userRole == 1 ? "diver" : "tourist");
      emit(UserRoleSelected());
    } else {
      emit(NoUserSelected());
    }
  }
}
