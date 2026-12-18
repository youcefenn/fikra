import "package:fikra/constants/MyColour.dart";
import "package:fikra/views/home/profile/edit_profile.dart";
import "package:firebase_auth/firebase_auth.dart";
import "package:flutter/material.dart";
import "package:get/get.dart";

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  final Mycolour mycolour = Mycolour();
  final user = FirebaseAuth.instance.currentUser;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        children: [
          SizedBox(height: 30),
          Stack(
            children: [
              CircleAvatar(
                backgroundColor: mycolour.mygrey02,
                radius: 60,

                backgroundImage: user?.photoURL != null ? NetworkImage(user!.photoURL!) : null,
                child: user?.photoURL == null ? const Icon(Icons.person) : null,
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: GestureDetector(
                  onTap: () {
                    Get.to(EditProfile());
                  },
                  child: CircleAvatar(
                    backgroundColor: mycolour.myblack,
                    child: Icon(Icons.edit_outlined, color: mycolour.mywhite),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 17),
          Text("${user!.displayName}", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
          // Text("${user!.}", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
          SizedBox(height: 30),
          Divider(height: 0.4, color: mycolour.myblack, radius: BorderRadius.circular(20)),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                children: [
                  Text("6.3K", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text("Followers", style: TextStyle(fontSize: 14)),
                ],
              ),
              Column(
                children: [
                  Text("11.8K", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text("Following", style: TextStyle(fontSize: 14)),
                ],
              ),
            ],
          ),
          SizedBox(height: 10),
          Divider(height: 0.4, color: mycolour.myblack, radius: BorderRadius.circular(20)),
          SizedBox(height: 20),
          GestureDetector(
            onTap: () {},
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(14.0),
                        child: Center(child: Icon(Icons.wallet_rounded)),
                      ),
                    ),
                    SizedBox(width: 10),
                    Text("My Wallet", style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500)),
                  ],
                ),
                Icon(Icons.arrow_forward_ios_rounded),
              ],
            ),
          ),
          SizedBox(height: 10),
          GestureDetector(
            onTap: () {},
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(14.0),
                        child: Center(child: Icon(Icons.local_attraction_outlined)),
                      ),
                    ),
                    SizedBox(width: 10),
                    Text("My Coupons", style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500)),
                  ],
                ),
                Icon(Icons.arrow_forward_ios_rounded),
              ],
            ),
          ),
          SizedBox(height: 10),
          GestureDetector(
            onTap: () {},
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(14.0),
                        child: Center(child: Icon(Icons.bookmarks_outlined)),
                      ),
                    ),
                    SizedBox(width: 10),
                    Text("Bookmarks", style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500)),
                  ],
                ),
                Icon(Icons.arrow_forward_ios_rounded),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
