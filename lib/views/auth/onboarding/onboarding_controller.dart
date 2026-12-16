import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';

class OnboardingController extends GetxController {
  final PageController pageController = PageController();

  void nextPage() {
    pageController.nextPage(duration: Duration(milliseconds: 300), curve: Curves.easeInOut);
  }

  void skipToLastPage() {
    pageController.animateToPage(
      2,
      duration: Duration(milliseconds: 500),
      curve: Curves.fastOutSlowIn,
    );
  }

  @override
  void onClose() {
    pageController.dispose();
    super.dispose();
  }
}
