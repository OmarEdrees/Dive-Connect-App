import 'package:bloc/bloc.dart';
import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:dive_connect/features/auth/complete_profile/diver/models/diver_model.dart';
import 'package:meta/meta.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
part 'get_divers_state.dart';

class GetDiversCubit extends Cubit<GetDiversState> {
  GetDiversCubit() : super(GetDiversLoading()) {
    getDivers();
  }
  List<DiverModel> divers = [];
  final supabase = getIt<SupabaseClient>();
  getDivers() async {
    try {
      final response = await supabase.from('divers_profiles').select();
      divers = response.map((e) => DiverModel.fromJson(e)).toList();
      emit(GetDiversSuccess());
    } on Exception catch (e) {
      emit(GetDiversFailure(errorMessage: e.toString()));
    }
  }
}
