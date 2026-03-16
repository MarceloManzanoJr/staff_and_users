import 'package:flutter/material.dart';
import 'package:innolab_app/utils/constant/colors.dart';
import 'package:innolab_app/utils/constant/size.dart';
import 'package:innolab_app/utils/helpers/helper_functions.dart';

class ACircularIcon extends StatelessWidget {
  const ACircularIcon({
    super.key,
    required this.icon,
    this.width,
    this.height,
    this.size = ASizes.lg,
    this.onPressed,
    this.color,
    this.backgroundColor,
  });

  final double? width, height, size;
  final IconData icon;
  final Color? color;
  final Color? backgroundColor;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor != null
            ? backgroundColor!
            : AHelperFunctions.isDarkMode(context)
                ? AColors.black.withOpacity(0.9)
                : AColors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(100),
      ),
      child: IconButton(onPressed: onPressed, icon: Icon(icon, color: color, size: size)),
    );
  }
}