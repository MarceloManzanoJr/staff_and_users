import 'package:flutter/material.dart';
import 'package:innolab_app/common/widgets/responsive/responsive_design.dart';
import 'package:innolab_app/screen/responsive/screens/desktop_layout.dart';
import 'package:innolab_app/screen/responsive/screens/mobile_layout.dart';
import 'package:innolab_app/screen/responsive/screens/tablet_layout.dart';

class ASiteTemplate extends StatelessWidget {
  const ASiteTemplate({
    super.key,
    this.desktop,
    this.tablet,
    this.mobile,
    this.useLayout = true,
  });

  final Widget? desktop;
  final Widget? tablet;
  final Widget? mobile;
  final bool useLayout;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:  AResponsiveWidget(
        desktop: useLayout ? DesktopLayout(body: desktop) : desktop ?? Container(), 
        tablet: useLayout ? TabletLayout(body: tablet ?? desktop) : tablet ?? desktop ?? Container(), 
        mobile: useLayout ? MobileLayout(body: mobile ?? desktop) : mobile ?? desktop ?? Container(),
      ),
    );
  }
}
