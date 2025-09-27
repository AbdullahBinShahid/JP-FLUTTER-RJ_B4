import 'package:flutter/material.dart';
import 'package:whatsup/components/notification_tile.dart';
import 'package:whatsup/screens/home/home_screen.dart';
import 'package:whatsup/screens/profile/profile_screen.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            height: 30,
          ),
          CircleAvatar(
            radius: 50,
          ),
          SizedBox(
            height: 30,
          ),
          NotificationTile(
            tileFunc: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => HomeScreen()));
              Navigator.pushAndRemoveUntil(context,
                MaterialPageRoute(builder: (context) => HomeScreen()),(route) => false,);
               
            },
            tileText: "Home",
          ),
          NotificationTile(
            tileFunc: () {
               Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (context) => ProfileScreen()));
            },
            tileText: "Profile",
          ),
        ],
      ),
    );
  }
}
