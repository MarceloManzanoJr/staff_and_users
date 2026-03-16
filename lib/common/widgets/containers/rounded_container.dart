import 'package:flutter/material.dart';
import 'package:innolab_app/utils/constant/colors.dart';
import 'package:innolab_app/utils/constant/size.dart';

class ARoundedContainer extends StatelessWidget {
  const ARoundedContainer({
    Key? key,
    this.child,
    
    this.radius = ASizes.cardRadiusLg,
    this.width,
    this.height,
    this.showBorder = false,
    this.showShadow = true,
    this.borderColor = AColors.borderPrimary,
    this.margin,
    this.padding = const EdgeInsets.all(ASizes.md),
    this.backgroundColor = AColors.white,
    this.onTap,
  }) : super(key: key);

  final Widget? child;
  final double radius;
  final double? width;
  final double? height;
  final bool showBorder;
  final bool showShadow;
  final Color borderColor;
  final EdgeInsets? margin;
  final EdgeInsets padding;
  final Color backgroundColor;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        padding: padding,
        margin: margin,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(radius),
          border: showBorder ? Border.all(color: borderColor) : null,
          boxShadow: [
            if (showShadow)
              BoxShadow(
                color: AColors.grey.withOpacity(0.1),
                spreadRadius: 5,
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
          ],
        ),
        child: child,
      ),
    );
  }
}
