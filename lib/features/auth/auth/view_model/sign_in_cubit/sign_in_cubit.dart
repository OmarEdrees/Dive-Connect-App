import 'dart:developer';
import 'package:bloc/bloc.dart';
import 'package:dive_connect/core/app_route/route_names.dart';
import 'package:dive_connect/core/cache/cache_helper.dart';
import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:dive_connect/core/network/supabase/auth/sign_in_with_password.dart';
import 'package:dive_connect/core/notifications/fcm_notification.dart';
import 'package:dive_connect/features/auth/auth/models/user_model.dart';
import 'package:dive_connect/features/auth/complete_profile/diver/models/diver_model.dart';
import 'package:dive_connect/features/auth/complete_profile/tourist/models/tourist_model.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'sign_in_state.dart';

class SignInCubit extends Cubit<SignInState> {
  SignInCubit() : super(SignInInitial());

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<ScaffoldState>();

  UserModel? userModel;

  Future<void> signIn() async {
    try {
      emit(SignInLoading());

      await signInWithPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      final isProfileCompleted = await saveUserModel();

      if (!isProfileCompleted) {
        emit(CompleteProfile(message: 'Please complete your profile'));
        return;
      }

      final role = getIt<CacheHelper>().getUserModel()!.role;

      emit(
        SignInSuccess(
          route: role == "tourist"
              ? RouteNames.homeScreen
              : RouteNames.diverHomeScreen,
        ),
      );
    } catch (e) {
      log("SignIn error: $e");
      emit(SignInFailure(errorMessage: e.toString()));
    }
  }

  /// return true => profile completed
  /// return false => profile not completed
  Future<bool> saveUserModel() async {
    try {
      final userId = getIt<SupabaseClient>().auth.currentUser!.id;

      final response = await getIt<SupabaseClient>()
          .from('users')
          .select()
          .eq("id", userId)
          .maybeSingle();

      if (response == null) return false;

      userModel = UserModel.fromJson(response);
      await getIt<CacheHelper>().saveUserModel(userModel!);

      final role = response['role'];

      if (role == 'diver') {
        final diverResponse = await getIt<SupabaseClient>()
            .from('divers_profiles')
            .select()
            .eq("user_id", userId)
            .maybeSingle();

        if (diverResponse == null) return false;

        await getIt<CacheHelper>()
            .saveDiverModel(DiverModel.fromJson(diverResponse));

        /// 🔔 FCM (معزول)
        await _subscribeToEmergencyTopic();
      } else {
        final touristResponse = await getIt<SupabaseClient>()
            .from('tourists_profiles')
            .select()
            .eq("user_id", userId)
            .maybeSingle();

        if (touristResponse == null) return false;

        await getIt<CacheHelper>()
            .saveTouristModel(TouristModel.fromJson(touristResponse));
      }

      await _updateUserToken();

      return true;
    } catch (e) {
      log("saveUserModel error: $e");
      return false;
    }
  }

  Future<void> _subscribeToEmergencyTopic() async {
    try {
      await getIt<NotificationsHelper>()
          .subscribeToTopic(topic: "emergency_assistance");
    } catch (e) {
      log("FCM topic subscribe error: $e");
    }
  }

  Future<void> _updateUserToken() async {
    try {
      final token = await getIt<FirebaseMessaging>().getToken();
      log("new token $token");
      if (token == null) return;

      final currentTokens = userModel!.tokens ?? [];

      if (!currentTokens.contains(token)) {
        await getIt<SupabaseClient>()
            .from("users")
            .update({"tokens": [...currentTokens, token]}).eq(
              "id",
              getIt<SupabaseClient>().auth.currentUser!.id,
            );
      }
    } catch (e) {
      log("update token error: $e");
    }
  }
}
