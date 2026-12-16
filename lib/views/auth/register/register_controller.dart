import 'package:get/state_manager.dart';

class RegisterController extends GetxController {
  bool visibility = true;
  bool confirmVisibility = true;
  bool check = false;
  void changVisibility() {
    visibility = !visibility;
    update(["visibility"]);
  }

  void changConfirmVisibility() {
    confirmVisibility = !confirmVisibility;
    update(["confirmVisibility"]);
  }

  void changeCheck() {
    check = !check;
    update(["check"]);
  }
}
