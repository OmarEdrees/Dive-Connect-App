import 'package:dive_connect/core/app_route/route_names.dart';
import 'package:dive_connect/features/auth/auth/views/screens/sign_in_screen.dart';
import 'package:dive_connect/features/auth/change_password/view_models/cubit/change_password_cubit.dart';
import 'package:dive_connect/features/auth/change_password/views/screens/change_password_screen.dart';
import 'package:dive_connect/features/auth/complete_profile/diver/views/screens/create_diver_account_screen.dart';
import 'package:dive_connect/features/auth/complete_profile/tourist/views/screens/create_tourist_account_screen.dart';
import 'package:dive_connect/features/auth/disclaimer/views/screens/disclaimer_screen.dart';
import 'package:dive_connect/features/auth/forget_password/views/screens/forget_password_screen.dart';
import 'package:dive_connect/features/auth/otp/views/screens/otp_screen.dart';
import 'package:dive_connect/features/auth/select_role/views/screens/select_user_role_screen.dart';
import 'package:dive_connect/features/chat/views/screens/chat_screen.dart';
import 'package:dive_connect/features/diver/add_trip/views/screens/add_trip_screen.dart';
import 'package:dive_connect/features/diver/home/views/screens/diver_home_screen.dart';
import 'package:dive_connect/features/diver/tourist_details/views/screens/tourist_profile_screen.dart';
import 'package:dive_connect/features/splash/views/screens/on_boarding_screen.dart';
import 'package:dive_connect/features/splash/views/screens/splash_screen.dart';
import 'package:dive_connect/features/tourist/about/views/screens/about_screen.dart';
import 'package:dive_connect/features/tourist/diver_details/views/screens/diver_details_screen.dart';
import 'package:dive_connect/features/tourist/help/views/screens/help_screen.dart';
import 'package:dive_connect/features/tourist/home/views/screens/tourist_home_screen.dart';
import 'package:dive_connect/features/tourist/map/views/screens/map_screen.dart';
import 'package:dive_connect/features/tourist/my_trips/views/screens/my_trips_screen_body.dart';
import 'package:dive_connect/features/tourist/our_location/views/screens/our_location_screen.dart';
import 'package:dive_connect/features/tourist/payment_methods/views/screens/payment_methods_screen.dart';
import 'package:dive_connect/features/tourist/privacy_and_policy/views/screens/privacy_policy_screen.dart';
import 'package:dive_connect/features/tourist/profile/views/screens/profile_screen.dart';
import 'package:dive_connect/features/tourist/settings/views/screens/settings_screen.dart';
import 'package:dive_connect/features/tourist/terms_and_conditions/views/screens/terms_and_conditions_screen.dart';
import 'package:dive_connect/features/tourist/trip_details/views/screens/trip_details_screeen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRoutes {
  static Map<String, Widget Function(BuildContext)> routes =
      <String, WidgetBuilder>{
    RouteNames.splashScreen: (context) => const SplashScreen(),
    RouteNames.onBoardingScreen: (context) => const OnBoardingScreen(),
    RouteNames.authScreen: (context) => const AuthScreen(),
    RouteNames.forgetPasswodScreen: (context) => const ForgetPasswordScreen(),
    RouteNames.otpScreen: (context) => const OtpScreen(),
    RouteNames.changePasswordScreen: (context) => BlocProvider(
          create: (context) => ChangePasswordCubit(),
          child: const ChangePasswordScreen(),
        ),
    RouteNames.SelectUserRole: (context) => const SelectUserRoleScreen(),
    RouteNames.disclaimerScreen: (context) => const DisclaimerScreen(),
    RouteNames.createTouristAccountScreen: (context) =>
        const CreateTouristAccountScreen(),
    RouteNames.createDiverAccountScreen: (context) =>
        const CreateDiverAccountScreen(),
    //
    RouteNames.homeScreen: (context) => const TouristHomeScreen(),
    RouteNames.profileScreen: (context) => const ProfileScreen(),
    RouteNames.settingsScreen: (context) => const SettingsScreen(),
    RouteNames.tripDetaisScreen: (context) => const TripDetailsScreen(),
    RouteNames.diverDetailsScreen: (context) => const DiverDetailsScreen(),
    RouteNames.mapScreen: (context) => const MapScreen(),
    RouteNames.diverHomeScreen: (context) => const DiverHomeScreen(),
    RouteNames.chatScreen: (context) => const ChatScreen(),
    RouteNames.touristDetailsScreen: (context) => const TouristDetailsScreen(),
    RouteNames.helpScreen: (context) => const HelpScreen(),
    RouteNames.aboutScreen: (context) => const AboutScreen(),
    RouteNames.privacyAndPolicyScreen: (context) => const PrivacyPolicyScreen(),
    RouteNames.termsAndConditionsScreen: (context) =>
        const TermsAndConditionsScreen(),
    RouteNames.paymentMethodsScreen: (context) => const PaymentMethodsScreen(),
    RouteNames.ourLocationScreen: (context) => const OurLocationScreen(),
    //
    RouteNames.myTripsScreen: (context) => const MyTripsScreen(),
    RouteNames.addTripScreen: (context) => const AddTripScreen(),
  };
}
