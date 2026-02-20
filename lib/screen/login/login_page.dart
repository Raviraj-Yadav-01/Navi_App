
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:my_app1/screen/dashboard_page/P1_Location.dart';
import 'package:my_app1/screen/signup/signup_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../constraints/AppRoutes.dart';
import '../uiHelper.dart';


class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  var emailController = TextEditingController();
  var passwordController = TextEditingController();

  bool isPasswordVisible = false;
  bool isLoading = false;
  bool isLogin = true;

  GlobalKey<FormState> mKey = GlobalKey();

  FirebaseAuth? fireAuth;

  @override
  void initState() {
    super.initState();
    fireAuth =  FirebaseAuth.instance;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff100f1f),
      body: Form(
        key: mKey,
        child: Padding(
          padding: const EdgeInsets.all(11.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(
                "Hi, Welcome Back",
                style: TextStyle(
                  fontFamily: "Poppins",
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              SizedBox(height: 11),

              TextFormField(
                style: TextStyle(color: Colors.white, fontSize: 16),

                validator: (value) {
                  final bool emailValid = RegExp(
                    r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~-]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                  ).hasMatch(value ?? "");

                  if (value == null || value.isEmpty) {
                    return "please enter your email";
                  } else if (!emailValid) {
                    return "please enter valid email";
                  } else {
                    return null;
                  }
                },

                controller: emailController,
                decoration: myFieldDecoration(
                  hint: "Enter your email...",
                  sHint: TextStyle(color: Colors.white),
                  label: "Email",
                  sLabel: TextStyle(color: Colors.white),
                ),
              ),

              SizedBox(height: 11),

              StatefulBuilder(
                builder: (context, ss) {
                  return TextFormField(
                    style: TextStyle(color: Colors.white, fontSize: 16),

                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "please enter your password";
                      } else {
                        return null;
                      }
                    },

                    controller: passwordController,
                    obscureText: !isPasswordVisible,

                    decoration: myFieldDecoration(
                      hint: "Enter your password...",
                      sHint: TextStyle(color: Colors.white),
                      label: "Password",
                      sLabel: TextStyle(color: Colors.white),
                      isPassword: true,
                      isPasswordVisible: isPasswordVisible,
                      onPasswordVisibilityTap: () {
                        isPasswordVisible = !isPasswordVisible;
                        ss(() {});
                      },
                    ),
                  );
                },
              ),

              SizedBox(height: 21),

              SizedBox(
                width:double.infinity,
                child: ElevatedButton(onPressed: ()async{

                  try{
                    UserCredential userCred = await fireAuth!.signInWithEmailAndPassword(
                        email: emailController.text,
                        password: passwordController.text
                    );

                    SharedPreferences prefs = await SharedPreferences.getInstance();
                    prefs.setString("userId", userCred.user!.uid);

                    Navigator.pushReplacement(context,MaterialPageRoute(builder:(context) =>LocationPage()));


                    if( userCred.user != null){
                      ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content:Text("User Logged in Successfully"),backgroundColor:Colors.green));
                    }else{
                      ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content:Text("Unable to User Longed in. "),backgroundColor:Colors.red));
                    }


                  } on FirebaseAuthException catch (e){
                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content:Text("Error : Invalid Credential"),backgroundColor:Colors.red));


                  }
                  catch(e){
                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content:Text("Error:${e.toString()}"),backgroundColor:Colors.red));
                  }
                }, child: Text("LogIn")),
              ),

              SizedBox(height: 11),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don't have an account?",
                    style: TextStyle(fontWeight: FontWeight.w400, color: Colors.white,),),
                  TextButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder:(context)=> SignUpPage()));

                    },
                    child: Text(
                      "Create now...",
                      style: TextStyle(
                        fontFamily: "regular",
                        color: Color(0xffff3952),
                      ),
                    ),
                  ),
                ],
              ),

            ],
          ),
        ),
      ),
    );
  }
}
