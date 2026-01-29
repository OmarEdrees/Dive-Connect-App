import 'package:bloc/bloc.dart';
import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'change_password_state.dart';

class ChangePasswordCubit extends Cubit<ChangePasswordState> {
  ChangePasswordCubit() : super(ChangePasswordInitial());
  //-- variables
  final formKey = GlobalKey<FormState>();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final supabase = getIt<SupabaseClient>();
  //-- methods
  changePassword() async {
    if (formKey.currentState!.validate()) {
      try {
        if (passwordController.text != confirmPasswordController.text) {
          emit(PasswordDontMatch());
          return;
        }
        emit(ChangePasswordLoading());
        await supabase.auth.updateUser(
          UserAttributes(password: passwordController.text),
        );
        emit(ChangePasswordSuccess());
      } catch (e) {
        emit(ChangePasswordFailure(errorMessage: e.toString()));
      }
    }
  }
}
