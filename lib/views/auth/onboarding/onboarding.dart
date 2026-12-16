import 'package:fikra/main.dart';
import 'package:flutter/material.dart';
import 'package:fikra/constants/MyColour.dart';
import 'package:get/get.dart';
import 'onboarding_controller.dart';
import 'package:fikra/widgets/custom_text.dart';
import 'package:fikra/widgets/custom_widgets.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  final controller = Get.put(OnboardingController());
  final Mycolour mycolour = Mycolour();
  int currentPage = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 20.0, right: 20, left: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () {
                          controller.skipToLastPage();
                        },
                        child: CustomText1(
                          text: "Skip",
                          fontFamily: "Inter",
                          color: mycolour.myblack,
                          fontSize: 23,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: PageView(
                    controller: controller.pageController,
                    onPageChanged: (value) {
                      setState(() {
                        currentPage = value;
                      });
                    },
                    children: [OnboardingPage1(), OnboardingPage2(), OnboardingPage3()],
                  ),
                ),
                RadioPage(currentPage: currentPage, pageCount: 3),
                SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: MaterialButton(
                    height: 60,
                    shape: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
                    color: mycolour.myblack,
                    onPressed: () {
                      if (currentPage == 2) {
                        Get.offAllNamed("Login");
                        sharedPref_auth!.setString("id", "1");
                      } else {
                        controller.nextPage();
                      }
                    },
                    child: CustomText1(
                      text: currentPage == 2 ? "Get Started" : "Next",
                      fontFamily: "Inter",
                      color: mycolour.mywhite,
                      fontSize: 23,
                    ),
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

// ignore: must_be_immutable
class OnboardingPage1 extends StatefulWidget {
  OnboardingPage1({super.key});

  @override
  State<OnboardingPage1> createState() => _OnboardingPage1State();
}

class _OnboardingPage1State extends State<OnboardingPage1> {
  Mycolour mycolour = Mycolour();
  final controller = Get.find<OnboardingController>();
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Image.asset("assets/images/onboarding1.jpg", fit: BoxFit.fitWidth),
        SizedBox(height: 15),
        Text(
          textAlign: TextAlign.center,
          "We provide The best\n Learning course & great\n mentors! ",
          style: TextStyle(fontFamily: "Inter", fontSize: 27),
        ),
      ],
    );
  }
}

class OnboardingPage2 extends StatefulWidget {
  OnboardingPage2({super.key});

  @override
  State<OnboardingPage2> createState() => _OnboardingPage2State();
}

class _OnboardingPage2State extends State<OnboardingPage2> {
  Mycolour mycolour = Mycolour();
  final controller = Get.find<OnboardingController>();
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Image.asset("assets/images/onboarding2.jpg", fit: BoxFit.fitWidth),
        SizedBox(height: 15),
        Text(
          textAlign: TextAlign.center,
          "Learn anytime and\n anywhere easily and\n conveniently ",
          style: TextStyle(fontFamily: "Inter", fontSize: 27),
        ),
      ],
    );
  }
}

class OnboardingPage3 extends StatefulWidget {
  OnboardingPage3({super.key});

  @override
  State<OnboardingPage3> createState() => _OnboardingPage3State();
}

class _OnboardingPage3State extends State<OnboardingPage3> {
  Mycolour mycolour = Mycolour();
  final controller = Get.find<OnboardingController>();
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Image.asset("assets/images/onboarding3.jpg", fit: BoxFit.fitWidth),
        SizedBox(height: 15),
        Text(
          textAlign: TextAlign.center,
          "Let’s improve your skills\n together with Fikra\n right now! ",
          style: TextStyle(fontFamily: "Inter", fontSize: 27),
        ),
      ],
    );
  }
}
