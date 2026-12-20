import 'package:fikra/main.dart';
import 'package:flutter/src/widgets/navigator.dart';
import 'package:get/get.dart';

class HomeMidleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    if (sharedPref_home?.getString("id") == null) return RouteSettings(name: "/LanguageView");

    return super.redirect(route);
  }
}
