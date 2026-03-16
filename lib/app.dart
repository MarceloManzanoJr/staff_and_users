import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:innolab_app/common/widgets/containers/rounded_container.dart';
import 'package:innolab_app/common/widgets/layouts/templates/sized_layout.dart';
import 'package:innolab_app/common/widgets/responsive/home_screen/home_desktop.dart';
import 'package:innolab_app/screen/auth/webPage/aSignInWeb.dart';
import 'package:innolab_app/screen/responsive/screens/desktop_layout.dart';
import 'package:innolab_app/utils/routes/app_routes.dart';
import 'package:innolab_app/utils/routes/routes.dart';
import 'package:innolab_app/utils/theme/theme.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: ATheme.lightTheme,
      darkTheme: ATheme.darkTheme,

      // getPages: AAppRoutes.pages,
      // initialRoute: ARoutes.login,

      home: DesktopLayout(),
      // unknownRoute: GetPage(name: ARoutes.notFound, page: () => const Scaffold(body: Center(child: Text('Page Not Found')))),
    );
  }
}

