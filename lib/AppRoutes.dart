
import 'package:flutter/Material.dart';
import 'package:my_app1/P3_AccCreate_page.dart';
import 'package:my_app1/P1_WelcomePage.dart';

import 'P5_HomePage.dart';
import 'P4_Login_page.dart';
import 'P1_Splash_page.dart';
import 'P6_Info_page.dart';

class AppRoutes {

    static const String Splash_page = "/Initial";
    static const String welcome_page = "/welcome";
    static const String accCreate_page = "/AccCreate";
    static const String login_page = "/loginPage";
    static const String home_page = "/homepage";
    static const String info_page = "/info";

    static Map<String, WidgetBuilder>  mRoutes = {
      AppRoutes.Splash_page : (_) => SplashPage(),
      AppRoutes.welcome_page : (_) => WelcomePage(),
      AppRoutes.accCreate_page : (_) => AccountCreate(),
      AppRoutes.login_page : (_) => LoginPage(),
      AppRoutes.home_page : (_) => HomePage(),
      AppRoutes.info_page : (_) => InfoPage(),
   };
  
}
