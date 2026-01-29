import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/core/utilies/styles/app_text_styles.dart';
import 'package:dive_connect/features/tourist/home/models/nav_bar_item_model.dart';
import 'package:flutter/material.dart';

class NavItem extends StatelessWidget {
  const NavItem({super.key, required this.item});
  final NavBarItemModel item;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => item.onTap!(item.index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.width * 0.02,
              vertical: SizeConfig.height * 0.01,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              item.icon,
              color: item.isSelected! ? Colors.white : Colors.grey.shade400,
              size: SizeConfig.width * 0.06,
            ),
          ),
          Text(
            item.label,
            style: AppTextStyles.title12White500.copyWith(
              fontSize: item.isSelected!
                  ? SizeConfig.width * 0.034
                  : SizeConfig.width * 0.03,
              color: item.isSelected! ? Colors.white : Colors.grey.shade400,
            ),
          ),
        ],
      ),
    );
  }
}

////////////////////////////////
