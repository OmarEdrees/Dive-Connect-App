import 'package:dive_connect/core/utilies/assets/images/app_images.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:flutter/material.dart';

class ActiveNowItem extends StatelessWidget {
  const ActiveNowItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        right: context.screenWidth * 0.02,
      ),
      child: Stack(
        children: [
          CircleAvatar(
            radius: context.screenWidth * 0.08,
            backgroundImage: AssetImage(
              AppImages.touristImage,
            ),
          ),
          Positioned(
            top: 0,
            right: 5,
            child: Icon(
              Icons.circle,
              color: Colors.green,
              size: context.screenWidth * 0.04,
            ),
          )
        ],
      ),
    );
  }
}
