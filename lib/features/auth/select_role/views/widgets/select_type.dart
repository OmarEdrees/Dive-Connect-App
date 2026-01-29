import 'package:dive_connect/core/utilies/extensions/app_extensions.dart';
import 'package:flutter/material.dart';

class SelectType extends StatelessWidget {
  const SelectType({
    super.key,
    required this.image,
    required this.isSelected,
    this.onTap,
  });
  final String image;
  final bool isSelected;
  final Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
          margin: EdgeInsets.only(bottom: context.screenHeight * 0.03),
          height: context.screenHeight * 0.22,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32),
            border:
                isSelected ? Border.all(color: Colors.white, width: 8) : null,
          ),
          child: Image.asset(
            image,
            fit: BoxFit.fill,
          )),
    );
  }
}
