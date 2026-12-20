import 'package:fikra/widgets/custom_button.dart';
import 'package:fikra/widgets/custom_text.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fikra/constants/MyColour.dart';
import 'package:fikra/constants/languaes.dart';

class LanguageView extends StatefulWidget {
  const LanguageView({super.key});

  @override
  State<LanguageView> createState() => _LanguageViewState();
}

class _LanguageViewState extends State<LanguageView> {
  final Mycolour mycolour = Mycolour();
  final user = FirebaseAuth.instance.currentUser;
  String? selectLanguage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {
                    Get.toNamed("PrimaryGoals");
                  },
                  child: Text("Skip", style: TextStyle(fontSize: 20, color: mycolour.mygrey02)),
                ),
              ],
            ),
            SizedBox(height: 20),
            CustomText1(
              text: "Hey,${user!.displayName}",
              fontFamily: "Inter",
              color: mycolour.myblack,
              fontSize: 24,
            ),
            SizedBox(height: 10),
            Text(
              "Please select your preferred language to facilitate communication.",
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 20),
            Wrap(
              runSpacing: 19,
              spacing: 18,
              children: Languaes.name.map((languae) {
                bool isSelected = selectLanguage == languae;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectLanguage = languae;
                    });
                  },
                  child: Container(
                    width: 100,
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: isSelected ? mycolour.myblack : mycolour.mygrey01,
                    ),
                    child: Center(
                      child: Text(
                        languae,
                        style: TextStyle(
                          fontSize: 15,
                          color: isSelected ? mycolour.mywhite : mycolour.myblack,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: 40),
            CustomButton1(
              onPress: () {
                Get.toNamed("/PrimaryGoals");
              },
              color: mycolour.myblack,
              text: "Select",
              fontColor: mycolour.mywhite,
              fontFamily: "Inter",
              fontsize: 20,
            ),
          ],
        ),
      ),
    );
  }
}
