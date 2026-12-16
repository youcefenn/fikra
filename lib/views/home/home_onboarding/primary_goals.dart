import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fikra/constants/MyColour.dart';
import 'package:fikra/widgets/custom_button.dart';
import 'package:fikra/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PrimaryGoals extends StatefulWidget {
  const PrimaryGoals({super.key});

  @override
  State<PrimaryGoals> createState() => _PrimaryGoalsState();
}

class _PrimaryGoalsState extends State<PrimaryGoals> {
  final Mycolour mycolour = Mycolour();
  bool? isSelected;
  String? selectGoal;
  Future<List<String>> getGoals() async {
    final snapshot = await FirebaseFirestore.instance.collection("primaryGoals").get();
    return snapshot.docs.map((doc) {
      return doc['title'] as String;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(left: 30),
        child: CustomButton1(
          onPress: () {
            Get.toNamed("SpendLearning");
          },
          color: mycolour.myblack,
          text: "Next",
          fontColor: mycolour.mywhite,
          fontFamily: "Inter",
          fontsize: 18,
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 20, top: 30, right: 20, bottom: 5),
            child: Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                IconButton(
                  onPressed: () {
                    Get.back();
                  },
                  icon: Icon(Icons.arrow_back_ios_new_outlined),
                ),
                CustomText1(
                  text: "Primary Goal",
                  fontFamily: "Inter",
                  color: mycolour.myblack,
                  fontSize: 23,
                ),

                GestureDetector(
                  onTap: () {
                    Get.toNamed("SpendLearning");
                  },
                  child: Text("Skip", style: TextStyle(fontSize: 17)),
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
                  "What is your main goal in learning something new?",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                FutureBuilder(
                  future: getGoals(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (snapshot.hasError) {
                      return Text("something went wrong");
                    }
                    final goals = snapshot.data ?? [];
                    return ListView.builder(
                      shrinkWrap: true,
                      itemCount: goals.length,
                      itemBuilder: (context, index) {
                        final goal = goals[index];
                        final isSelected = selectGoal == goal;

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectGoal = goal;
                            });
                          },
                          child: ListTile(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                              side: BorderSide(
                                color: isSelected ? mycolour.myblack : mycolour.mywhite,
                              ),
                            ),
                            title: Text(
                              goal,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                              ),
                            ),
                            trailing: Checkbox(
                              value: isSelected,
                              onChanged: (value) {
                                setState(() {
                                  selectGoal = goal;
                                });
                              },
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
