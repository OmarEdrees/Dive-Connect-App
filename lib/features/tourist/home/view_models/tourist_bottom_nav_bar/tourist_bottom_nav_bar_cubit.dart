import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'tourist_bottom_nav_bar_state.dart';

class TouristBottomNavBarCubit extends Cubit<int> {
  TouristBottomNavBarCubit() : super(0);

  void changeIndex(int index) {
    emit(index);
  }
}
