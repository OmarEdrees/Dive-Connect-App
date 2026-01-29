import 'package:dive_connect/features/auth/change_password/views/widgets/change_password_screen_body.dart';
import 'package:flutter/material.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ChangePasswordScreenBody(),
    );
  }
}