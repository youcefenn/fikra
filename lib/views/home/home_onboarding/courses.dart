import 'package:fikra/main.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fikra/constants/MyColour.dart';
import 'package:fikra/widgets/custom_button.dart';
import 'package:fikra/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Courses extends StatefulWidget {
  const Courses({super.key});

  @override
  State<Courses> createState() => _CoursesState();
}

class _CoursesState extends State<Courses> {
  final Mycolour mycolour = Mycolour();
  bool? isSelected = false;
  Future<List> getCourses() async {
    final snapshot = await FirebaseFirestore.instance.collection("courses").get();

    return snapshot.docs.map((doc) {
      return doc.id;
    }).toList();
  }

  Future<List<String>> getSubCourses(String cource) async {
    final snapshot1 = await FirebaseFirestore.instance
        .collection("courses")
        .doc(cource)
        .collection("subCoucrses")
        .get();
    return snapshot1.docs.map((doc) => doc.id).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(left: 30),
        child: CustomButton1(
          onPress: () {
            Get.toNamed("Home");
            sharedPref_home!.setString("id", "1");
          },
          color: mycolour.myblack,
          text: "Next",
          fontColor: mycolour.mywhite,
          fontFamily: "Inter",
          fontsize: 20,
        ),
      ),
      body: Column(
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
                  text: "Select Courses",
                  fontFamily: "Inter",
                  color: mycolour.myblack,
                  fontSize: 23,
                ),
                TextButton(
                  onPressed: () {
                    Get.toNamed("Home");
                    sharedPref_home!.setString("id", "1");
                  },
                  child: Text("Skip", style: TextStyle(fontSize: 20, color: mycolour.mygrey02)),
                ),
              ],
            ),
          ),
          Divider(height: 3, thickness: 1),
          Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                Text(
                  textAlign: TextAlign.center,
                  "Choose at least 1 course that interests you to study now.",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                FutureBuilder(
                  future: getCourses(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return CircularProgressIndicator();
                    }
                    if (snapshot.hasError) {
                      return Center(child: Text("something went wrong"));
                    }
                    final data = snapshot.data ?? [];
                    return ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: data.length,
                      itemBuilder: (context, index) {
                        final course = data[index];
                        return Column(
                          children: [
                            ExpansionTile(
                              title: Text(course),

                              children: [
                                FutureBuilder(
                                  future: getSubCourses(course),
                                  builder: (context, snapshot) {
                                    if (snapshot.connectionState == ConnectionState.waiting) {
                                      return CircularProgressIndicator();
                                    }
                                    if (snapshot.hasError) {
                                      return Center(child: Text("something went wrong"));
                                    }
                                    final subCourses = snapshot.data ?? [];

                                    return ListView.builder(
                                      itemCount: subCourses.length,
                                      itemBuilder: (context, index) {
                                        String? selectCourse;
                                        return GestureDetector(
                                          onTap: () {
                                            setState(() {
                                              isSelected = selectCourse == subCourses[index];
                                            });
                                          },
                                          child: ListTile(
                                            selected: isSelected!,
                                            title: Text(subCourses[index]),
                                            leading: Checkbox(
                                              value: isSelected,
                                              onChanged: (value) {
                                                setState(() {
                                                  selectCourse = subCourses[index];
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
                            Divider(height: 3, thickness: 1),
                          ],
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
