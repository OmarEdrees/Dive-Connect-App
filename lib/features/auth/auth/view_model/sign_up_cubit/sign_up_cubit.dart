import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:dive_connect/core/app_route/route_names.dart';
import 'package:dive_connect/core/cache/cache_helper.dart';
import 'package:dive_connect/core/constants/error_handler.dart';
import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:dive_connect/core/network/supabase/auth/sign_in_with_google.dart';
import 'package:dive_connect/core/network/supabase/database/add_data.dart';
import 'package:dive_connect/features/auth/auth/models/user_model.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit() : super(SignUpInitial());
  final userNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  Future<void> signUp() async {
    try {
      emit(SignUpLoading());
      if (formKey.currentState!.validate()) {
        if (phoneController.text.length != 11) {
          emit(SignUpFailure(
              errorMessage: "Phone number must be 11 digits long."));
          return;
        }
        if (passwordController.text != confirmPasswordController.text) {
          emit(PasswordDontMatch());
          return;
        }
        final response = await getIt<SupabaseClient>().auth.signUp(
              email: emailController.text.trim(),
              password: passwordController.text,
            );

        final userId = response.user?.id;
        if (userId != null) {
          await addData(tableName: 'users', data: {
            'id': userId,
            'name': userNameController.text,
            'email': emailController.text.trim(),
            'phone': phoneController.text,
            'role': getIt<CacheHelper>().getData(key: 'userRole'),
            "status": getIt<CacheHelper>().getData(key: 'userRole') ==
                    userRole.diver.name
                ? UserStatus.pending.name
                : UserStatus.approved.name,
            "tokens": [await getIt<FirebaseMessaging>().getToken()]
          });
        }
        emit(
          SignUpSuccess(
            route: getIt<CacheHelper>().getData(key: 'userRole') == 'diver'
                ? RouteNames.createDiverAccountScreen
                : RouteNames.createTouristAccountScreen,
            userId: userId!,
          ),
        );
      }
    } on Exception catch (e) {
      log('000000000000000000000${e.toString()}');
      emit(SignUpFailure(errorMessage: ErrorHandler.getErrorMessage(e)));
    }
  }

  ////// sign in
  googleSignIn() {
    signInWithGoogle();
  }
}
