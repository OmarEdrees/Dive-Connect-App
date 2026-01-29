import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:dive_connect/app/my_app.dart';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:flutter/material.dart';

void showCustomDialog({
  required String title,
  required String description,
  required DialogType dialogType,
  Function() ?btnOkOnPress
}) {
  AwesomeDialog(
    context: navigatorKey.currentState!.context,
    dialogType: dialogType,
    animType: AnimType.bottomSlide,
    title: title,
    desc: description,
    btnCancelOnPress: () {},
    btnCancelColor: AppColors.primaryColor,
    btnOkOnPress:btnOkOnPress?? () {},
    btnOkColor: AppColors.primaryColor,
    headerAnimationLoop: true,
    customHeader: Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.primaryColor.withOpacity(0.1),
      ),
      child: Icon(
        _getDialogIcon(dialogType),
        size: 50,
        color: AppColors.primaryColor,
      ),
    ),
  ).show();
}

IconData _getDialogIcon(DialogType type) {
  switch (type) {
    case DialogType.success:
      return Icons.check_circle;
    case DialogType.error:
      return Icons.error;
    case DialogType.warning:
      return Icons.warning;
    case DialogType.info:
      return Icons.info;
    default:
      return Icons.help;
  }
}
