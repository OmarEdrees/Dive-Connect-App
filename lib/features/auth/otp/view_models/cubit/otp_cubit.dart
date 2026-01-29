import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:meta/meta.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'otp_state.dart';

class OtpCubit extends Cubit<OtpState> {
  OtpCubit({required this.email}) : super(OtpInitial());
  final String email;
  // var
  final supabase = getIt<SupabaseClient>();
  verifyOtp({required String otp}) async {
    emit(OtpLoading());
    try {
      await supabase.auth.verifyOTP(
        type: OtpType.recovery,
        token: otp,
        email: email,
      );
      emit(OtpSuccess());
    } catch (e) {
      emit(OtpFailure(message: e.toString()));
    }
  }
  // resend otp
  resendOtp() async {
    try {
      emit(ResendOtpLoading());
      await supabase.auth.resetPasswordForEmail(email);
      emit(ResendOtpSuccess());
    } catch (e) {
      log(e.toString());
      emit(ResendOtpFailure(message: e.toString()));
    }
  }
}
