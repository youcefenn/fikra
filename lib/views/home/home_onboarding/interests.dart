import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fikra/widgets/custom_button.dart';
import 'package:fikra/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:fikra/constants/MyColour.dart';
import 'package:get/get.dart';

class Interests extends StatefulWidget {
  const Interests({super.key});

  @override
  State<Interests> createState() => _InterestsState();
}

class _InterestsState extends State<Interests> {
  final Mycolour mycolour = Mycolour();
  String? selectInterest;
  bool isSelected = false;
  Future<List<String>> GetSpend() async {
    final snapShot = await FirebaseFirestore.instance.collection("interests").get();
    return snapShot.docs.map((dec) {
      return dec["title"] as String;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(left: 30),
        child: CustomButton1(
          onPress: () {
            Get.toNamed("Courses");
          },
          color: mycolour.myblack,
          text: "Next",
          fontColor: mycolour.mywhite,
          fontFamily: "Inter",
          fontsize: 20,
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 20, top: 30, right: 20, bottom: 5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () {
                    Get.back();
                  },
                  icon: Icon(Icons.arrow_back_ios_new),
                ),
                CustomText1(
                  text: "Choose Interests",
                  fontFamily: "Inter",
                  color: mycolour.myblack,
                  fontSize: 23,
                ),
                TextButton(
                  onPressed: () {
                    Get.toNamed("Courses");
                  },
                  child: Text("Skip", style: TextStyle(fontSize: 20, color: mycolour.mygrey02)),
                ),
              ],
            ),
          ),

          Divider(height: 3, thickness: 1),
          SizedBox(height: 25),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                Text(
                  textAlign: TextAlign.center,
                  "Choose 3 or more areas you are interested",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),
                FutureBuilder(
                  future: GetSpend(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(child: CircularProgressIndicator());
                    }
                    if (snapshot.hasError) {
                      return Center(child: Text("something went wrong!"));
                    }
                    final interest = snapshot.data ?? [];

                    return Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: interest.map((interests) {
                        isSelected = selectInterest == interests;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectInterest = interests;
                            });
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: isSelected ? mycolour.myblack : mycolour.mywhite,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: mycolour.mygrey02),
                            ),
                            height: 40,
                            child: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: Text(
                                interests,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: isSelected ? mycolour.mywhite : mycolour.myblack,
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    );
                  },
                ),
                SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
