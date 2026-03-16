import 'package:flutter/material.dart';
import 'package:innolab_app/utils/constant/size.dart';

class AResponsiveWidget extends StatelessWidget {
  const AResponsiveWidget({
    super.key,
    required this.desktop,
    required this.tablet,
    required this.mobile,
  });

  final Widget desktop;
  final Widget tablet;
  final Widget mobile;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, constraints) {
        if (constraints.maxWidth >= ASizes.desktopScreenSize) {
          return desktop;
        } else if (constraints.maxWidth < ASizes.desktopScreenSize &&
            constraints.maxWidth >= ASizes.tabletScreenSize) {
          return tablet;
        } else {
          return mobile;
        }
      },
    );
  }
}
