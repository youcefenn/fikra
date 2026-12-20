import 'package:fikra/firebase_options.dart';
import 'package:fikra/middleware/auth_midleware.dart';
import 'package:fikra/middleware/home_midleware.dart';
import 'package:fikra/views/auth/login/login.dart';
import 'package:fikra/views/auth/login/login_with_password.dart';
import 'package:fikra/views/auth/onboarding/onboarding.dart';
import 'package:fikra/views/auth/register/register.dart';
import 'package:fikra/views/home/home.dart';
import 'package:fikra/views/home/home_onboarding/courses.dart';
import 'package:fikra/views/home/home_onboarding/interests.dart';
import 'package:fikra/views/home/home_onboarding/language_view.dart';
import 'package:fikra/views/home/home_onboarding/primary_goals.dart';
import 'package:fikra/views/home/home_onboarding/spend_learning.dart';
import 'package:fikra/views/home/profile/edit_profile.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

SharedPreferences? sharedPref_auth, sharedPref_home;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  sharedPref_auth = await SharedPreferences.getInstance();
  sharedPref_home = await SharedPreferences.getInstance();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(Main());
}

class Main extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      theme: ThemeData(scaffoldBackgroundColor: Colors.white),

      debugShowCheckedModeBanner: false,
      initialRoute: "/",
      getPages: [
        GetPage(name: "/", page: () => Onboarding(), middlewares: [AuthMidleware()]),
        GetPage(name: "/Register", page: () => Register()),
        GetPage(name: "/Login", page: () => Login()),
        GetPage(name: "/LoginWithPassword", page: () => LoginWithPassword()),
        GetPage(name: "/Home", page: () => Home(), middlewares: [HomeMidleware()]),
        GetPage(name: "/LanguageView", page: () => LanguageView()),
        GetPage(name: "/PrimaryGoals", page: () => PrimaryGoals()),
        GetPage(name: "/SpendLearning", page: () => SpendLearning()),
        GetPage(name: "/Interests", page: () => Interests()),
        GetPage(name: "/Courses", page: () => Courses()),
        GetPage(name: "/editProfile", page: () => EditProfile()),
      ],
    );
  }
}
