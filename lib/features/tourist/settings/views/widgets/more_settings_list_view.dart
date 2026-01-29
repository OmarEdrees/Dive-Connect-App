import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/features/tourist/profile/models/profile_option_model.dart';
import 'package:dive_connect/features/tourist/profile/views/widgets/profile_option_tile.dart';
import 'package:flutter/material.dart';

class MoreSettingsListView extends StatelessWidget {
  const MoreSettingsListView({
    super.key,
    required this.moreOptions,
  });

  final List<OptionItemModel> moreOptions;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        padding: EdgeInsets.only(
          bottom: context.screenHeight * 0.12,
        ),
        itemCount: moreOptions.length,
        itemBuilder: (context, index) {
          return OptionItemTile(option: moreOptions[index]);
        },
        separatorBuilder: (context, index) => Padding(
          padding: EdgeInsets.symmetric(
            horizontal: context.screenWidth * 0.35,
          ),
          child: const Divider(color: Colors.white, thickness: 0.5),
        ),
      ),
    );
  }
}
