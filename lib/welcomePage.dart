import 'package:flutter/Material.dart';
import 'package:my_app1/screen/signup/signup_page.dart';

import 'constraints/AppRoutes.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          Container(
            height: double.infinity,
            width: double.infinity,
            color: Colors.blueAccent,
            child: Image(
              image: AssetImage("assets/images/homeImage.jpg"),
              fit: BoxFit.cover,
              filterQuality: FilterQuality.high,
            ),
          ),

          Positioned(
            bottom: 600,
            left: 5,
            right: 5,
            child: Container(
              height: 150,
              width: double.infinity,
              decoration: BoxDecoration(color: Colors.transparent),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Welcome To Indian",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 34,
                    ),
                  ),

                  Text(
                    "Discover places that speak to your heart",
                    maxLines: 2,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            top: 450,
            child: Container(
              padding: EdgeInsets.only(top: 35),
              height: 350,
              width: 360,
              decoration: BoxDecoration(
                color: Colors.blueGrey,
                borderRadius: BorderRadius.circular(27),
              ),
              child: Column(
                children: [

                  Container(
                    height: 50,
                    width: 330,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 40,
                          width: 40,
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(31),
                          ),
                          child: ClipOval(
                            child: Image(
                              image: AssetImage("assets/images/googleImage.jpg",),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Text("Login with Google", style: TextStyle(fontSize: 15,
                            fontWeight: FontWeight.w500,color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 11),

                  Container(height: 50, width: 330,
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(25),),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container( height: 40, width: 40,
                          decoration: BoxDecoration( color: Colors.green,
                            borderRadius: BorderRadius.circular(31),
                          ),
                          child: ClipOval(
                            child: Image(image: AssetImage("assets/images/facebook icons photos.jpg",),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Text("Login with Facebook", style: TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w500, color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 11),

                  InkWell(
                    onTap: () {
                      Navigator.push(context,MaterialPageRoute(builder: (context) => SignUpPage()));
                    },
                    child: Container(
                      height: 50,
                      width: 330,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Already have an account? ",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                          ),

                          Text(
                            "LogIn ",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Colors.blue,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
