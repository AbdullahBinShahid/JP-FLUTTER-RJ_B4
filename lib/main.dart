import 'package:flutter/material.dart';
import 'package:whatsup/screens/home/home_screen.dart';
import 'package:whatsup/screens/notification/notification_screen.dart';

void main(){
runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: NotificationScreen(),);
  }
}