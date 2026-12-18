import 'package:fikra/constants/MyColour.dart';
import 'package:fikra/views/home/bookmarks/bookmarks.dart';
import 'package:fikra/views/home/chat/chat.dart';
import 'package:fikra/views/home/home_controller.dart';
import 'package:fikra/views/home/my_courses/my_courses.dart';
import 'package:fikra/views/home/profile/profile.dart';
import 'package:fikra/widgets/custom_text.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:stylish_bottom_bar/stylish_bottom_bar.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final user = FirebaseAuth.instance.currentUser;
  final Mycolour mycolour = Mycolour();
  final controller = Get.put(HomeController());
  int selected = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: StylishBottomBar(
        option: AnimatedBarOptions(
          iconSize: 32,
          barAnimation: BarAnimation.drop,
          iconStyle: IconStyle.animated,
          opacity: 0.3,
        ),
        // option: BubbleBarOptions(
        //   barStyle: BubbleBarStyle.horizotnal,
        //   // barStyle: BubbleBarStyle.vertical,
        //   bubbleFillStyle: BubbleFillStyle.fill,
        //   // bubbleFillStyle: BubbleFillStyle.outlined,
        //   opacity: 0.3,
        // ),
        // option: DotBarOptions(
        //   dotStyle: DotStyle.tile,
        //   gradient: const LinearGradient(
        //     colors: [Colors.deepPurple, Colors.pink],
        //     begin: Alignment.topLeft,
        //     end: Alignment.bottomRight,
        //   ),
        // ),
        items: [
          BottomBarItem(
            icon: const Icon(Icons.home_filled),

            title: const Text(""),
            selectedColor: Colors.deepOrange,
            unSelectedColor: Colors.black,
          ),
          BottomBarItem(
            icon: const Icon(Icons.bookmarks_outlined),
            title: const Text(""),
            selectedColor: Colors.deepOrange,
            unSelectedColor: Colors.black,
          ),
          BottomBarItem(
            icon: const Icon(Icons.menu_book_rounded),
            title: const Text(""),
            selectedColor: Colors.deepOrange,
            unSelectedColor: Colors.black,
          ),
          BottomBarItem(
            icon: const Icon(Icons.message),
            title: const Text(""),
            selectedColor: Colors.deepOrange,
            unSelectedColor: Colors.black,
          ),
          BottomBarItem(
            icon: const Icon(Icons.person_outline_sharp),
            title: const Text(""),
            selectedColor: Colors.deepOrange,
            unSelectedColor: Colors.black,
          ),
        ],

        fabLocation: StylishBarFabLocation.center,
        hasNotch: false,
        currentIndex: selected,
        onTap: (index) {
          setState(() {
            selected = index;
            controller.changePage(selected);
            print(selected);
          });
        },
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 10, top: 30, right: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(onPressed: () {}, icon: Icon(Icons.settings)),
                CustomText1(
                  text: "Fikra",
                  fontFamily: "Inter",
                  color: mycolour.myblack,
                  fontSize: 21,
                ),
                IconButton(onPressed: () {}, icon: Icon(Icons.notifications_none_sharp)),
              ],
            ),
          ),
          Divider(
            height: 1,
            color: mycolour.myblack,
            thickness: 0.8,
            radius: BorderRadius.circular(20),
          ),
          Expanded(
            child: PageView(
              onPageChanged: (value) {
                setState(() {
                  selected = value;
                });
              },
              controller: controller.pageController,
              children: [Home1(), Bookmarks(), MyCourses(), Chat(), Profile()],
            ),
          ),
        ],
      ),
    );
  }
}

class Home1 extends StatefulWidget {
  const Home1({super.key});

  @override
  State<Home1> createState() => _Home1State();
}

class _Home1State extends State<Home1> {
  final user = FirebaseAuth.instance.currentUser;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            "Hey, ${user!.displayName}",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Text("  Find a course you want to learn"),
        ],
      ),
    );
  }
}
