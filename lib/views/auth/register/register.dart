import 'package:fikra/views/auth/register/register_controller.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:floating_snackbar/floating_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:fikra/widgets/custom_text.dart';
import 'package:fikra/constants/MyColour.dart';
import 'package:get/get.dart';
import 'package:fikra/widgets/custom_text_field.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:fikra/widgets/custom_button.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController name = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController phone = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();
  final controller = Get.put(RegisterController());

  final Mycolour mycolour = Mycolour();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: formKey,
        child: Padding(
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
                      icon: Icon(Icons.arrow_back_ios_new),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                CustomText1(
                  text: "Create Your Account",
                  fontFamily: "Inter",
                  color: mycolour.myblack,
                  fontSize: 30,
                ),
                SizedBox(height: 20),
                CustomTextField1(
                  label: "Name",
                  value: "name",
                  controller: name,
                  visibility: false,
                  prefixIcon: Icons.person_outline,
                ),
                SizedBox(height: 10),
                CustomTextField1(
                  label: "Email",
                  value: "Email",
                  controller: email,
                  visibility: false,
                  prefixIcon: Icons.email_outlined,
                ),
                SizedBox(height: 10),
                Container(
                  padding: EdgeInsets.only(left: 10),
                  height: 66,
                  decoration: BoxDecoration(
                    color: mycolour.mygrey01,
                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: InternationalPhoneNumberInput(
                    onInputChanged: (PhoneNumber number) {
                      print(number.phoneNumber);
                    },
                    onInputValidated: (bool value) {
                      print(value);
                    },
                    selectorConfig: SelectorConfig(selectorType: PhoneInputSelectorType.DIALOG),
                    maxLength: 10,
                    ignoreBlank: false,
                    autoValidateMode: AutovalidateMode.disabled,
                    selectorTextStyle: TextStyle(color: Colors.black),
                    initialValue: PhoneNumber(),
                    textFieldController: phone,
                    formatInput: false,
                    keyboardType: TextInputType.numberWithOptions(signed: true, decimal: true),
                    inputBorder: OutlineInputBorder(borderSide: BorderSide.none),
                    onSaved: (PhoneNumber number) {
                      print('On Saved: $number');
                    },
                  ),
                ),
                SizedBox(height: 10),
                GetBuilder<RegisterController>(
                  id: "visibility",
                  builder: (controller) => CustomTextField1(
                    label: "password",
                    value: "password",
                    controller: password,
                    visibility: controller.visibility,
                    prefixIcon: Icons.lock_outline,
                    suffix: () {
                      controller.changVisibility();
                    },
                    suffixIcon: controller.visibility ? Icons.visibility : Icons.visibility_off,
                  ),
                ),
                SizedBox(height: 10),
                GetBuilder<RegisterController>(
                  id: "confirmVisibility",
                  builder: (controller) => CustomTextField1(
                    label: "confirm password",
                    value: "confirm password",
                    controller: confirmPassword,
                    visibility: controller.confirmVisibility,
                    prefixIcon: Icons.lock_outline,
                    suffix: () {
                      controller.changConfirmVisibility();
                    },
                    suffixIcon: controller.confirmVisibility
                        ? Icons.visibility
                        : Icons.visibility_off,
                  ),
                ),
                Row(
                  children: [
                    GetBuilder<RegisterController>(
                      id: "check",

                      builder: (controller) => Checkbox(
                        value: controller.check,
                        checkColor: mycolour.mywhite,
                        activeColor: mycolour.myblack,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(7),
                        ),
                        onChanged: (value) {
                          controller.changeCheck();
                        },
                      ),
                    ),
                    Text("Remember Me"),
                  ],
                ),
                SizedBox(height: 10),
                CustomButton1(
                  onPress: () async {
                    if (name.text.isEmpty ||
                        email.text.isEmpty ||
                        phone.text.isEmpty ||
                        password.text.isEmpty ||
                        confirmPassword.text.isEmpty ||
                        password.text != confirmPassword.text) {
                      FloatingSnackBar.show(
                        context,
                        'fill all fields',
                        leading: const Icon(Icons.error_outline_outlined, color: Colors.amber),
                        backgroundColor: const Color(0xFF311B92),
                        animation: FloatingSnackBarAnimation.scale,
                        position: FloatingSnackBarPosition.top,
                      );
                      return;
                    }
                    try {
                      final userCredential = await FirebaseAuth.instance
                          .createUserWithEmailAndPassword(
                            email: email.text,
                            password: password.text,
                          );
                      await userCredential.user?.updateDisplayName(name.text);
                      await userCredential.user?.updatePhoneNumber(
                        phone.text as PhoneAuthCredential,
                      );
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
                        "weak-password" => "week password",
                        "email-already-in-use" => "email already use",
                        "invalid-email" => "enter a valid email",
                        _ => "something went wrong",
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
                  text: "Sign Up",
                  fontColor: mycolour.mywhite,
                  fontFamily: "Inter",
                  fontsize: 15,
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an account? ",
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                    ),
                    TextButton(
                      onPressed: () {
                        Get.offAndToNamed("Login");
                      },
                      child: Text(
                        "Sign In",
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
