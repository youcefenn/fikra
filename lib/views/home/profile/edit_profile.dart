import 'dart:typed_data';

import 'package:fikra/constants/MyColour.dart';
import 'package:fikra/widgets/custom_button.dart';
import 'package:fikra/widgets/custom_text_field.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:floating_snackbar/floating_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  final user = FirebaseAuth.instance.currentUser;
  final Mycolour mycolour = Mycolour();
  final TextEditingController name = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _phone = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text("Profile Edit", style: TextStyle(fontSize: 19, fontWeight: FontWeight.w600)),
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back_ios_new_rounded),
        ),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(color: Colors.black, radius: BorderRadius.circular(20)),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 30),
              Stack(
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundImage: user?.photoURL != null
                        ? NetworkImage("${user!.photoURL}")
                        : null,
                    child: user?.photoURL == null ? Icon(Icons.person) : null,
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: () async {
                        FloatingSnackBar.show(
                          context,
                          "currently unabailable",
                          leading: const Icon(Icons.error_outline, color: Colors.amber),
                          backgroundColor: const Color.fromARGB(255, 28, 3, 136),
                          animation: FloatingSnackBarAnimation.scale,
                          position: FloatingSnackBarPosition.top,
                        );
                      },
                      child: CircleAvatar(
                        backgroundColor: mycolour.myblack,
                        child: Icon(Icons.photo_camera, color: mycolour.mywhite),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              CustomTextField1(
                prefixIcon: Icons.person,
                label: "${user!.displayName}",
                visibility: false,
                value: '',
                controller: name,
              ),
              SizedBox(height: 10),
              CustomTextField1(
                prefixIcon: Icons.email_outlined,
                label: "${user!.email}",
                visibility: false,
                value: '${user!.email}',
                controller: _email,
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
                  initialValue: PhoneNumber(isoCode: '213', phoneNumber: "${user!.phoneNumber}"),
                  textFieldController: _phone,
                  formatInput: false,
                  keyboardType: TextInputType.numberWithOptions(signed: true, decimal: true),
                  inputBorder: OutlineInputBorder(borderSide: BorderSide.none),
                  onSaved: (PhoneNumber number) {
                    print('On Saved: $number');
                  },
                ),
              ),
              SizedBox(height: 30),
              CustomButton1(
                onPress: () async {
                  if (!name.text.isEmpty) {
                    await user?.updateDisplayName(name.text);
                  }
                  if (!_email.text.isEmpty) {
                    await user?.verifyBeforeUpdateEmail(_email.text);
                  }
                  if (!_phone.text.isEmpty) {
                    await user?.updatePhoneNumber(_phone.text as PhoneAuthCredential);
                  }

                  Get.back();
                },
                color: mycolour.myblack,
                text: "Save changes",
                fontColor: mycolour.mywhite,
                fontFamily: "Inter",
                fontsize: 19,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
