import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class CustomTouristTimeLineTile extends StatelessWidget {
  const CustomTouristTimeLineTile({
    super.key,
    this.isEnd = false,
    this.isDone = false,
    required this.title,
  });
  final bool isEnd, isDone;
  final String title;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: isEnd ? context.screenWidth * 0.15 : context.screenWidth * 0.3,
        height: context.screenHeight * 0.06,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  isDone ? Icons.circle : Icons.circle_outlined,
                  size: context.screenWidth * 0.05,
                  color: isDone ? AppColors.secondryColor : Colors.grey,
                ),
                isEnd
                    ? const SizedBox()
                    : Expanded(
                        child: Divider(
                          thickness: 2,
                          color: isDone ? AppColors.secondryColor : Colors.grey,
                        ),
                      )
              ],
            ),
            Text(
              title,
              style: AppTextStyles.title12White300,
            )
          ],
        ),
      ),
    );
  }
}
