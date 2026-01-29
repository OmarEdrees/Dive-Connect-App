import 'package:bloc/bloc.dart';
import 'package:dive_connect/core/network/supabase/auth/change_password.dart';
import 'package:flutter/material.dart';
part 'forget_password_state.dart';

class ForgetPasswordCubit extends Cubit<ForgetPasswordState> {
  ForgetPasswordCubit() : super(ForgetPasswordInitial());
  final emailController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  forgetPasswordForEmail() async {
    try {
      if (formKey.currentState!.validate()) {
        emit(ForgetPasswordLoading());
        await forgetPassword(emailController.text);
        emit(ForgetPasswordSuccess(
          email: emailController.text.trim(),
        ));
      }
    } on Exception catch (e) {
      emit(ForgetPasswordFailure(errorMessage: e.toString()));
    }
  }
}
