import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/features/auth/otp/view_models/cubit/otp_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OtpSuccessIcon extends StatelessWidget {
  const OtpSuccessIcon({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OtpCubit, OtpState>(
      buildWhen: (previous, current) =>
          previous is OtpSuccess || current is OtpSuccess,
      builder: (context, state) {
        return AnimatedScale(
          scale: state is OtpSuccess ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 400),
          curve: Curves.elasticOut,
          child: AnimatedOpacity(
            opacity: state is OtpSuccess ? 1 : 0,
            duration: const Duration(milliseconds: 300),
            child: Container(
              padding: EdgeInsets.symmetric(
                vertical: SizeConfig.height * 0.01,
                horizontal: SizeConfig.width * 0.02,
              ),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    Colors.green.shade400,
                    Colors.green.shade600
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.green.shade300.withOpacity(0.3),
                    blurRadius: 20,
                    spreadRadius: 2,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Icon(
                Icons.check_rounded,
                color: Colors.white,
                size: SizeConfig.height * 0.04,
              ),
            ),
          ),
        );
      },
    );
  }
}

