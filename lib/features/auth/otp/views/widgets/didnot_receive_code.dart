import 'dart:async';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/auth/otp/view_models/cubit/otp_cubit.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DidnotReceiveCode extends StatefulWidget {
  const DidnotReceiveCode({super.key});

  @override
  State<DidnotReceiveCode> createState() => _DidnotReceiveCodeState();
}

class _DidnotReceiveCodeState extends State<DidnotReceiveCode> {
  int secondsRemaining = 0;
  Timer? timer;

  void startCountdown() {
    setState(() {
      secondsRemaining = 55; // مدة Supabase Rate Limit
    });

    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (secondsRemaining == 0) {
        t.cancel();
      } else {
        setState(() {
          secondsRemaining--;
        });
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OtpCubit, OtpState>(
      builder: (context, state) {
        bool isLoading = state is ResendOtpLoading;
        return RichText(
          text: TextSpan(
            text: "Didn't receive the code? ",
            style: AppTextStyles.title12White54,
            children: [
              TextSpan(
                text: isLoading
                    ? 'Sending...'
                    : (secondsRemaining > 0
                        ? 'Resend in $secondsRemaining s'
                        : 'Resend'),
                style: AppTextStyles.title12WhiteUnderline,
                recognizer: (isLoading || secondsRemaining > 0)
                    ? null
                    : (TapGestureRecognizer()
                      ..onTap = () {
                        context.read<OtpCubit>().resendOtp();
                        startCountdown();
                      }),
              ),
            ],
          ),
        );
      },
    );
  }
}
