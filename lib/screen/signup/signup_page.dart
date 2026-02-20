import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/Material.dart';

import '../login/login_page.dart';
import '../uiHelper.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  var nameController = TextEditingController();
  var emailController = TextEditingController();
  var mobNoController = TextEditingController();
  var passwordController = TextEditingController();
  var confirmPasswordController = TextEditingController();

  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;
  bool isCreatingAccount = false;

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  FirebaseAuth? fireAuth;
  //To handling user
  FirebaseFirestore? firebaseFirestore;
  CollectionReference? userRef;

  @override
  void initState() {
    super.initState();
    //initialize
    fireAuth = FirebaseAuth.instance;
    firebaseFirestore = FirebaseFirestore.instance;
    userRef = firebaseFirestore!.collection("users");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff100f1f),

      body: Form(
        key: formKey,
        child: Padding(
          padding: const EdgeInsets.only(
            left: 11.0,
            right: 11.0,
            top: 100,
            bottom: 11,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Create Account",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 11),

                TextFormField(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "please enter your name";
                    } else {
                      return null;
                    }
                  },
                  controller: nameController,
                  keyboardType: TextInputType.name,
                  style: TextStyle(color: Colors.white, fontSize: 16),
                  decoration: myFieldDecoration(
                    hint: "Enter your name...",
                    sHint: TextStyle(color: Colors.white),
                    label: "Name",
                    sLabel: TextStyle(color: Colors.white),
                  ),
                ),
                SizedBox(height: 11),

                TextFormField(
                  onChanged: (value) {},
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
                  keyboardType: TextInputType.emailAddress,
                  style: TextStyle(color: Colors.white, fontSize: 16),
                  decoration: myFieldDecoration(
                    hint: "Enter your email...",
                    sHint: TextStyle(color: Colors.white),
                    label: "email",
                    sLabel: TextStyle(color: Colors.white),
                  ),
                ),
                SizedBox(height: 11),

                TextFormField(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "please enter your mobile number";
                    }

                    if (value.length != 10) {
                      return "please enter your 10 digit mobile number";
                    }

                    return null;
                  },
                  controller: mobNoController,
                  keyboardType: TextInputType.phone,
                  style: TextStyle(color: Colors.white, fontSize: 16),
                  decoration: myFieldDecoration(
                    hint: "Enter your mobile number...",
                    sHint: TextStyle(color: Colors.white),
                    label: "mobile number",
                    sLabel: TextStyle(color: Colors.white),
                  ),
                ),
                SizedBox(height: 11),

                StatefulBuilder(
                  builder: (context, ss) {
                    return TextFormField(
                      validator: (value) {
                        final bool passwordValid = RegExp(
                          r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$',
                        ).hasMatch(value ?? "");

                        if (value == null || value.isEmpty) {
                          return "please enter your password";
                        } else if (!passwordValid) {
                          return "please enter a valid password";
                        } else {
                          return null;
                        }
                      },

                      controller: passwordController,
                      obscureText: !isPasswordVisible,
                      style: TextStyle(color: Colors.white, fontSize: 16),
                      decoration: myFieldDecoration(
                        hint: "Enter your password here...",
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
                SizedBox(height: 11),

                TextFormField(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "please retype your password";
                    } else if (passwordController.text != value) {
                      return "password doesn't match ";
                    } else {
                      return null;
                    }
                  },
                  controller: confirmPasswordController,
                  obscureText: !isConfirmPasswordVisible,
                  style: TextStyle(color: Colors.white, fontSize: 16),

                  decoration: myFieldDecoration(
                    hint: "retype your password here...",
                    sHint: TextStyle(color: Colors.white),
                    label: "Confirm password",
                    sLabel: TextStyle(color: Colors.white),
                    isPassword: true,
                    isPasswordVisible: isConfirmPasswordVisible,
                    onPasswordVisibilityTap: () {
                      isConfirmPasswordVisible = !isConfirmPasswordVisible;
                      setState(() {});
                    },
                  ),
                ),

                SizedBox(height: 21),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      if (formKey.currentState!.validate()) {
                        try {
                          UserCredential userCred = await fireAuth!
                              .createUserWithEmailAndPassword(
                                email: emailController.text,
                                password: passwordController.text,
                              );

                          if (userCred.user != null) {
                            DocumentReference newUser = await userRef!.doc(
                              userCred.user!.uid,
                            );

                            newUser.set({
                              "name": nameController.text,
                              "email": emailController.text,
                              "mob": mobNoController.text,
                              "createdAt": DateTime.now().millisecondsSinceEpoch
                                  .toString(),
                            });
                            print(
                              "User Created SuccessFully wit userId : ${userCred.user!.uid}",
                            );

                            Navigator.pop(context);

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("UserCreated Successfully!!"),
                                backgroundColor: Colors.green,
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Error,Unable to create user"),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        } on FirebaseAuthException catch (e) {
                          if (e.code == 'weak password') {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Your Password is Weak')),
                            );
                          } else if (e.code == 'Email already in use') {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('error: ${e.toString()}')),
                            );
                          }
                        } catch (e) {
                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(SnackBar(content: Text('error')));
                        }
                      }
                    },
                    child: Text("Sign Up"),
                  ),
                ),

                SizedBox(height: 5),

                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "if already have an account,",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: 3),
                      Text(
                        " login now...",
                        style: TextStyle(
                          color: Color(0xffff3952),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
