import 'package:fikra/widgets/custom_text.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fikra/constants/MyColour.dart';
import 'package:fikra/widgets/custom_button.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  Future<UserCredential> signInWithGoogle() async {
    try {
      await GoogleSignIn.instance.initialize(
        serverClientId: '551443127611-c4qdeiqago84t72lugett35c2lgj2jln.apps.googleusercontent.com',
      );

      final GoogleSignInAccount googleUser = await GoogleSignIn.instance.authenticate();

      final GoogleSignInAuthentication googleAuth = googleUser.authentication;
      print("ID TOKEN: ${googleAuth.idToken}");

      final credential = GoogleAuthProvider.credential(idToken: googleAuth.idToken);

      final userCredential = await FirebaseAuth.instance.signInWithCredential(credential);
      if (userCredential.user != null) {
        Get.offAllNamed("/Home");
      }
      return userCredential;
    } catch (e) {
      print("==============================${e}");
      throw Exception('Google sign-in failed: $e');
    }
  }

  Mycolour mycolour = Mycolour();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 20),
            Image.asset("assets/images/interface.jpg.png"),
            SizedBox(height: 30),
            CustomText1(
              text: "Let’s You In",
              fontFamily: "Inter",
              color: mycolour.myblack,
              fontSize: 30,
            ),
            SizedBox(height: 20),
            SocialMButton(
              onPress: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(content: Text("comming soon")),
                );
              },
              color: mycolour.mywhite,
              text: "Continue With Facebook",
              icon: FontAwesomeIcons.facebook,
              fontColor: mycolour.myblack,
              fontFamily: "Inter",
              fontsize: 20,
            ),
            SizedBox(height: 15),
            SocialMButton(
              onPress: () {
                signInWithGoogle();
              },
              color: mycolour.mywhite,
              text: "Continue With Google",
              icon: FontAwesomeIcons.google,
              fontColor: mycolour.myblack,
              fontFamily: "Inter",
              fontsize: 20,
            ),
            SizedBox(height: 15),
            SocialMButton(
              onPress: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(content: Text("comming soon")),
                );
              },
              color: mycolour.mywhite,
              text: "Continue With Apple",
              icon: FontAwesomeIcons.apple,
              fontColor: mycolour.myblack,
              fontFamily: "Inter",
              fontsize: 20,
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 8, left: 20),
                    child: Divider(
                      height: 3,
                      thickness: 1,
                      color: mycolour.myblack,
                      radius: BorderRadius.circular(20),
                    ),
                  ),
                ),
                CustomText1(text: "or", fontFamily: "Inter", color: mycolour.myblack, fontSize: 18),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8.0, right: 20),
                    child: Divider(height: 3, thickness: 1, color: mycolour.myblack),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            CustomButton1(
              onPress: () {
                Get.toNamed("LoginWithPassword");
              },
              color: mycolour.myblack,
              text: "Sign In With Password",
              fontColor: mycolour.mywhite,
              fontFamily: "Inter",
              fontsize: 18,
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Don’t have an account?", style: TextStyle(fontSize: 16)),
                TextButton(
                  onPressed: () {
                    Get.toNamed("Register");
                  },
                  child: Text(
                    "Sing Up",
                    style: TextStyle(
                      fontSize: 16,
                      fontFamily: "Inter",
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
