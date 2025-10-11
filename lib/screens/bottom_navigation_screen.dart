import 'package:flutter/material.dart';

class BottomNavigationScreen extends StatefulWidget {
  BottomNavigationScreen({super.key});

  @override
  State<BottomNavigationScreen> createState() => _BottomNavigationScreenState();
}

class _BottomNavigationScreenState extends State<BottomNavigationScreen> {
  int selectedScreen = 0;

  List screensList = [
    Container(
      color: Colors.red,
      child: Center(
          child: Text(
        "Home",
        style: TextStyle(fontSize: 40),
      )),
    ),
    Container(
      color: Colors.yellow,
      child: Center(
          child: Text(
        "About",
        style: TextStyle(fontSize: 40),
      )),
    )
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: screensList[selectedScreen],
        bottomNavigationBar: BottomNavigationBar(
            currentIndex: selectedScreen,
            selectedFontSize: 25,
            onTap: (value) {
              print("Taping on bottom $value");
              setState(() {
                selectedScreen = value;
              });
            },
            items: [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
              BottomNavigationBarItem(icon: Icon(Icons.info), label: "About"),
            ]));
  }
}
