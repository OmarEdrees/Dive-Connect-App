import 'package:dive_connect/app/my_app.dart';
import 'package:dive_connect/app/view_models/language_cubit/language_cubit.dart';
import 'package:dive_connect/core/di/dependancy_injection.dart';
import 'package:dive_connect/core/notifications/fcm_notification.dart';
import 'package:dive_connect/firebase_options.dart';
import 'package:dive_connect/generated/codegen_loader.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print("Handling a background message: ${message.messageId}");
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await Supabase.initialize(
    url: 'https://diougywgfmfzlzybczbh.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImRpb3VneXdnZm1memx6eWJjemJoIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjQwNTgwMTcsImV4cCI6MjA3OTYzNDAxN30.l6M3BY7UgNzU4LrcgZIoTu6Vzc_Wkn-1yV96OoGfTwg',
  );

  await setupDI();
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  await getIt<NotificationsHelper>().initNotifications();
  getIt<NotificationsHelper>().setupFirebaseMessaging();
  await EasyLocalization.ensureInitialized();
  runApp(
    EasyLocalization(
      assetLoader: CodegenLoader(),
      supportedLocales: [
        Locale('en'),
        Locale('ar'),
        Locale('de'),
        Locale('fr'),
        Locale('ru'),
        Locale('pl'),
        Locale('cs'),
      ],
      path: 'assets/lang',
      fallbackLocale: Locale('en'),
      child: BlocProvider(
        // اجعل الـ Provider هنا
        create: (context) => LocalizationCubit(),
        child: const MyApp(),
      ),
    ),
  );
}
