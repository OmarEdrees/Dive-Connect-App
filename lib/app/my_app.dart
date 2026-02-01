import 'package:dive_connect/core/app_route/app_routes.dart';
import 'package:dive_connect/core/app_route/route_names.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/app/view_models/language_cubit/language_cubit.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LocalizationCubit(),
      child: BlocBuilder<LocalizationCubit, Locale>(
        builder: (context, locale) {
          SizeConfig.init(context);
          return MaterialApp(
            navigatorKey: navigatorKey,
            debugShowCheckedModeBanner: false,
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            theme: ThemeData(
              scaffoldBackgroundColor: AppColors.primaryColor,
            ),
            locale: context.locale,
            //locale: context.read<LocalizationCubit>().state,
            routes: AppRoutes.routes,
            initialRoute: RouteNames.splashScreen,
          );
        },
      ),
    );
  }
}
