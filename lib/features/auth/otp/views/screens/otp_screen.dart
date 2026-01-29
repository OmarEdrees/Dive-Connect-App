
import 'package:dive_connect/features/auth/otp/view_models/cubit/otp_cubit.dart';
import 'package:dive_connect/features/auth/otp/views/widgets/otp_screen_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as String;
    return Scaffold(
      body: BlocProvider(
        create: (context) => OtpCubit(email: args),
        child: OtpScreenBody(),
      ),
    );
  }
}

