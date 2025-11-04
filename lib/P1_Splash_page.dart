
import 'dart:async';

import 'package:flutter/Material.dart';

import 'AppRoutes.dart';

class SplashPage extends StatelessWidget{
  @override
  Widget build(BuildContext context){

    Timer(Duration(seconds:3), (){
      Navigator.pushReplacementNamed(context, AppRoutes.welcome_page);
    });

    return Scaffold(
      body:Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            FlutterLogo(size:200),

            SizedBox(height:11),

            Text("Travel Agency",style:TextStyle(
              fontSize:40,fontWeight:FontWeight.bold,
            )
            )

          ]
        ),
      )
    );
  }
}

