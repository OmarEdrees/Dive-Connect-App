import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/features/tourist/my_chats/views/widgets/active_now_item.dart';
import 'package:flutter/material.dart';

class ActiveNowListView extends StatelessWidget {
  const ActiveNowListView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: context.screenHeight * 0.08,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return ActiveNowItem();
        },
      ),
    );
  }
}

