import 'package:flutter/material.dart';

class SocialMediaImageButton extends StatelessWidget {
  const SocialMediaImageButton({
    super.key,
    this.onTap,
    required this.image,
  });
  final Function()? onTap;
  final String image;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Image.asset(image),
    );
  }
}
