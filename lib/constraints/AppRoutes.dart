
import 'package:flutter/Material.dart';
import 'package:my_app1/welcomePage.dart';

import '../screen/dashboard_page/P1_Location.dart';
import '../screen/dashboard_page/dashboard_page.dart';
import '../screen/login/login_page.dart';
import '../screen/signup/signup_page.dart';
import '../screen/splash_page/splash_page.dart';
import '../P6_Info_page.dart';

class AppRoutes {

    static const String Splash_page = "/Initial";
    static const String welcome_page = "/welcome";
    static const String login_page = "/loginPage";
    static const String signup_page = "/loginPage";
    static const String dashBoard = "/dashboard";
    static const String location_page = "/homepage";
    static const String info_page = "/info";

    static Map<String, WidgetBuilder>  mRoutes = {
      AppRoutes.Splash_page : (_) => SplashPage(),
      AppRoutes.welcome_page : (_) => WelcomePage(),
      AppRoutes.login_page : (_) => LoginPage(),
      AppRoutes.signup_page : (_) => SignUpPage(),
      AppRoutes.dashBoard : (_) => DashBoardPage(),
      AppRoutes.location_page : (_) => LocationPage(),
      AppRoutes.info_page : (_) => InfoPage(),
   };
  
}
