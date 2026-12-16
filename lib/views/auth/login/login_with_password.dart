import 'package:fikra/views/auth/login/login_controller.dart';
import 'package:fikra/widgets/custom_text.dart';
import 'package:fikra/widgets/custom_text_field.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:floating_snackbar/floating_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:fikra/constants/MyColour.dart';
import 'package:fikra/widgets/custom_button.dart';

class LoginWithPassword extends StatefulWidget {
  const LoginWithPassword({super.key});

  @override
  State<LoginWithPassword> createState() => _LoginWithPasswordState();
}

class _LoginWithPasswordState extends State<LoginWithPassword> {
  final controller = Get.put(LoginController());
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final Mycolour mycolour = Mycolour();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Get.back();
                    },
                    icon: Icon(Icons.arrow_back_ios_new_sharp),
                  ),
                ],
              ),
              SizedBox(height: 40),
              CustomText1(
                text: "Login To Your Account",
                fontFamily: "Inter",
                color: mycolour.myblack,
                fontSize: 29,
              ),
              SizedBox(height: 50),
              CustomTextField1(
                visibility: false,
                prefixIcon: Icons.email_outlined,
                controller: email,
                label: "Email",
                value: "Email",
              ),

              SizedBox(height: 20),
              GetBuilder<LoginController>(
                id: "visibility",
                builder: (controller) => CustomTextField1(
                  prefixIcon: Icons.lock_outline,
                  label: "Password",
                  value: "ppassword",
                  controller: password,
                  visibility: controller.visibility,
                  suffix: () {
                    setState(() {
                      controller.changVisibility();
                    });
                  },
                  suffixIcon: controller.visibility ? Icons.visibility : Icons.visibility_off,
                ),
              ),
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      GetBuilder<LoginController>(
                        id: "check",
                        builder: (controller) => Checkbox(
                          checkColor: mycolour.mywhite,
                          activeColor: mycolour.myblack,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(7),
                          ),
                          value: controller.check,

                          onChanged: (value) {
                            controller.changeCheck();
                          },
                        ),
                      ),
                      Text("Remember Me"),
                    ],
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text("Forget password?", style: TextStyle(fontSize: 14)),
                  ),
                ],
              ),
              SizedBox(height: 20),
              CustomButton1(
                onPress: () async {
                  if (email.text.isEmpty || password.text.isEmpty) {
                    FloatingSnackBar.show(
                      context,
                      'please enter email and password',
                      leading: const Icon(Icons.error_outline_outlined, color: Colors.amber),
                      backgroundColor: const Color(0xFF311B92),
                      animation: FloatingSnackBarAnimation.scale,
                      position: FloatingSnackBarPosition.top,
                    );
                    return;
                  }

                  try {
                    await FirebaseAuth.instance.signInWithEmailAndPassword(
                      email: email.text,
                      password: password.text,
                    );
                    Get.offAllNamed("Home");
                  } on FirebaseAuthException catch (e) {
                    if (!mounted) {
                      return;
                    }
                    final message = switch (e.code) {
                      'user-not-found' ||
                      'wrong-password' ||
                      'invalid-credential' => 'Email or password is incorrect.',
                      'invalid-email' => 'Please enter a valid email address.',
                      'too-many-requests' => 'Too many attempts. Please try again later.',
                      'network-request-failed' => 'Check your internet connection and try again.',
                      _ => 'Unable to sign in. Please try again.',
                    };
                    FloatingSnackBar.show(
                      context,
                      message,
                      leading: const Icon(Icons.error_outline, color: Colors.amber),
                      backgroundColor: const Color.fromARGB(255, 28, 3, 136),
                      animation: FloatingSnackBarAnimation.scale,
                      position: FloatingSnackBarPosition.top,
                    );
                  }
                },
                color: mycolour.myblack,
                text: "Sign in",
                fontColor: mycolour.mywhite,
                fontFamily: "Inter",
                fontsize: 19,
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 10.0),
                      child: Divider(thickness: 1, color: mycolour.myblack),
                    ),
                  ),
                  Text("or continue with"),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Divider(thickness: 1, color: mycolour.myblack),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      padding: EdgeInsets.all(10),

                      decoration: BoxDecoration(borderRadius: BorderRadiusDirectional.circular(10)),
                      child: FaIcon(FontAwesomeIcons.facebook, size: 30),
                    ),
                  ),
                  SizedBox(width: 20),
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      padding: EdgeInsets.all(10),

                      decoration: BoxDecoration(borderRadius: BorderRadiusDirectional.circular(10)),
                      child: FaIcon(FontAwesomeIcons.google, size: 30),
                    ),
                  ),
                  SizedBox(width: 20),

                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      padding: EdgeInsets.all(10),

                      decoration: BoxDecoration(borderRadius: BorderRadiusDirectional.circular(10)),
                      child: FaIcon(FontAwesomeIcons.apple, size: 30),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don’t have an account? ",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                  TextButton(
                    onPressed: () {
                      Get.toNamed("Register");
                    },
                    child: Text(
                      "Sign Up",
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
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
