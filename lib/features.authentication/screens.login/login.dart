import 'package:flutter/material.dart';
import 'package:innolab_app/common/widgets/layouts/templates/sized_layout.dart';
import 'package:innolab_app/features.authentication/screens.login/responsive_screens/login_desktop.dart';
import 'package:innolab_app/features.authentication/screens.login/responsive_screens/login_mobile.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ASiteTemplate(useLayout: false, desktop: LoginDesktopTablet(), mobile: LoginMobile());
  }
}