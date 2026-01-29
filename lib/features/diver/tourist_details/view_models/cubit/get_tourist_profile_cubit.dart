import 'package:bloc/bloc.dart';
import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:dive_connect/features/diver/tourist_details/models/tourist_profile_model.dart';
import 'package:meta/meta.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
part 'get_tourist_profile_state.dart';

class GetTouristProfileCubit extends Cubit<GetTouristProfileState> {
  GetTouristProfileCubit({required this.id})
      : super(GetTouristProfileInitial());
  final String id;
  TouristModel? tourist;
  final supabase = getIt<SupabaseClient>();
  getTouristProfile() async {
    try {
      emit(GetTouristProfileLoading());
      final resonse = await supabase
          .from("tourists_profiles")
          .select()
          .eq("user_id", id)
          .single();
        tourist = TouristModel.fromJson(resonse);
        emit(GetTouristProfileSuccess());
    } catch (e) {
      emit(GetTouristProfileFailure(error: e.toString()));
    }
  }
}
