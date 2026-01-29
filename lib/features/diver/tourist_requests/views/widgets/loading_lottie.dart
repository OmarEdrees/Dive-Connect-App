import 'package:dive_connect/core/utilies/assets/lotties/app_lotties.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class LoadingLottie extends StatelessWidget {
  const LoadingLottie({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Lottie.asset(AppLotties.loadingLottie),
    );
  }
}
