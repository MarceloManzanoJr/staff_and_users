import 'package:flutter/widgets.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:innolab_app/utils/routes/routes.dart';

class ARouteMiddlware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    print(
      '---------------------Middleware is Called----------------------------------'
    );
    final isAuthenticated = false;
    return isAuthenticated ? null : const RouteSettings(name: ARoutes.home);
  }
}
