
import 'package:flutter/Material.dart';
import 'package:my_app1/AppRoutes.dart';

void main(){
  runApp(TouristApp());
}

class TouristApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
       // home:TouristPage(),

      initialRoute: AppRoutes.Splash_page,
      routes: AppRoutes.mRoutes
    );
  }
}

// class MyTouristApp extends State<TouristPage>{
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold();
//   }
// }