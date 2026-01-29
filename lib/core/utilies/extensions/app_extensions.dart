import 'package:dive_connect/features/auth/complete_profile/diver/view_model/create_diver_account_cubit.dart';
import 'package:dive_connect/features/auth/complete_profile/tourist/veiw_models/create_tourist_account_cubit.dart';
import 'package:dive_connect/features/auth/forget_password/veiw_models/forget_password_cubit/forget_password_cubit.dart';
import 'package:dive_connect/features/auth/auth/view_model/sign_in_cubit/sign_in_cubit.dart';
import 'package:dive_connect/features/auth/select_role/veiw_models/user_data_cubit.dart';
import 'package:dive_connect/features/auth/auth/view_model/sign_up_cubit/sign_up_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

extension ContextExtensions on BuildContext {
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;
  SignInCubit get signInCubit => read<SignInCubit>();
  SignUpCubit get signUpCubit => read<SignUpCubit>();
  ForgetPasswordCubit get forgetPasswordCubit => read<ForgetPasswordCubit>();
  UserRoleCubit get userData => read<UserRoleCubit>();
  CreateTouristAccountCubit get createTouristAccountCubit => read<CreateTouristAccountCubit>();
  CreateDiverAccountCubit get createDiverAccountCubit => read<CreateDiverAccountCubit>();
  // navigation
  void pop() => Navigator.pop(this);
  void pushNamed(String routeName, {Object? arguments}) => Navigator.pushNamed(this, routeName, arguments: arguments);
  void pushReplacementNamed(String routeName, {Object? arguments}) => Navigator.pushReplacementNamed(this, routeName, arguments: arguments);
  void pushNamedAndRemoveUntil(String routeName, {Object? arguments}) => Navigator.pushNamedAndRemoveUntil(this, routeName, (route) => false, arguments: arguments); 
}