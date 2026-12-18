import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final PageController pageController = PageController();
  void changePage(int index) {
    pageController.jumpToPage(index);
  }

  @override
  void onClose() {
    pageController.dispose();
    super.dispose();
  }
}
