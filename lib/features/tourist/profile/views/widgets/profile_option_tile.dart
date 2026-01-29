import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/tourist/profile/models/profile_option_model.dart';
import 'package:flutter/material.dart';

class OptionItemTile extends StatelessWidget {
  final OptionItemModel option;

  const OptionItemTile({super.key, required this.option});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(option.icon, color: Colors.white),
      title: Text(option.title, style: AppTextStyles.title20WhiteW500),
      trailing: const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white),
      onTap: option.onTap,
    );
  }
}
