
import 'dart:async';
import 'package:flutter/Material.dart';
import '../login/login_page.dart';


class SplashPage extends StatefulWidget{
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {

  @override
  Widget build(BuildContext context) {

    ///
    Timer(Duration(seconds:3), (){
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (context) => LoginPage())
      );
    });

    return Scaffold(
      body: Container(
        //  Setting the Gradient Background
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF0D47A1), // Deep Blue at the top
              Color(0xFF001133), // Near Black/Dark Blue at the bottom
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                 Text('Travel', style: TextStyle( color: Colors.white, fontSize: 48,
                    fontWeight: FontWeight.bold, fontStyle: FontStyle.italic,
                    fontFamily: 'Cursive')),

                 SizedBox(width: 10),

                 Icon( Icons.public, color: Colors.white, size: 40),
              ],
            ),
            SizedBox(height: 20),

            // The Tagline
             Text('Find Your Dream\nDestination With Us',
              textAlign: TextAlign.center, style: TextStyle(
                color: Colors.white70, fontSize: 18,
                letterSpacing: 1.2, height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
