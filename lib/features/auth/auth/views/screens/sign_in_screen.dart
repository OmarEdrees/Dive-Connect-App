import 'package:dive_connect/features/auth/auth/views/widgets/auth_screen_body.dart';
import 'package:flutter/material.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AuthScreenBody(),
    );
  }
}
