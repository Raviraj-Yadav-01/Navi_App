
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/Material.dart';
import 'package:my_app1/constraints/AppRoutes.dart';
import 'package:my_app1/firebase/firebase_options.dart';

import 'screen/splash_page/splash_page.dart';

void main()async{

  //That ensure firebase is initialized in your project
  WidgetsFlutterBinding.ensureInitialized();

  //firebase initialize
  await Firebase.initializeApp(options:DefaultFirebaseOptions.currentPlatform);
  runApp(TouristApp());
}

class TouristApp extends StatelessWidget{
  const TouristApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
       home:SplashPage(),

      initialRoute: AppRoutes.Splash_page,
      routes: AppRoutes.mRoutes
    );
  }
}

