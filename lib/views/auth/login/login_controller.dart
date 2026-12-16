import 'package:get/state_manager.dart';

class LoginController extends GetxController {
  bool visibility = true;
  bool check = false;
  void changVisibility() {
    visibility = !visibility;
    update(["visibility"]);
  }

  void changeCheck() {
    check = !check;
    update(["check"]);
  }
}
