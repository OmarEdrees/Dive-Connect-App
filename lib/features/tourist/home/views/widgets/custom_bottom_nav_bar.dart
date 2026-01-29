import 'dart:ui';
import 'package:dive_connect/core/utilies/colors/app_colors.dart';
import 'package:dive_connect/core/utilies/sizes/sized_config.dart';
import 'package:dive_connect/features/tourist/home/models/nav_bar_item_model.dart';
import 'package:dive_connect/features/tourist/home/views/widgets/nav_item.dart';
import 'package:flutter/material.dart';

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onTap,
    required this.items,
  });
  final int selectedIndex;
  final Function(int) onTap;
  final List<NavBarItemModel> items;
  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: SizeConfig.height * 0.01,
      left: SizeConfig.width * 0.03,
      right: SizeConfig.width * 0.03,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(32),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
          child: Container(
            height: SizeConfig.height * 0.085,
            decoration: BoxDecoration(
              color: AppColors.thirdColor.withOpacity(0.6),
              borderRadius: BorderRadius.circular(32),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: items
                  .map(
                    (item) => NavItem(
                      item: item.copyWith(
                        isSelected: selectedIndex == item.index,
                        onTap: onTap,
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ),
      ),
    );
  }
}
