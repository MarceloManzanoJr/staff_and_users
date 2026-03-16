import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:innolab_app/app.dart';
import 'package:innolab_app/common/widgets/responsive/quote_screen/qoute_desktop.dart';
import 'package:innolab_app/features.authentication/screens.login/login.dart';
import 'package:innolab_app/utils/routes/routes.dart';
import 'package:innolab_app/utils/routes/routes_middleware.dart';

class AAppRoutes {
  static final List<GetPage> pages = [
    GetPage(name: ARoutes.login, page: () => const LoginScreen()),
    // GetPage(name: ARoutes.quote, page: () => const QouteDesktopScreen(), middlewares: [ARouteMiddlware()]),

    
    
  ];
}



