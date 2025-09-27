import 'package:flutter/material.dart';
import 'package:whatsup/components/calculator_button.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int count = 0;
  @override
  void initState() {
    print("Calling InitState Method");

    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    print("Calling Dispose Method");

    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print("Calling Build Method");
    return Scaffold(
      floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.yellow,
          onPressed: () {
            setState(() {
              count++;
            });
            print("Callling floating action button $count");
               Navigator.pop(context);
          },
          child: Icon(Icons.add)),
      bottomNavigationBar: Container(
        color: Colors.blue,
        height: 50,
      ),
      appBar: AppBar(
        title: Container(
          color: Colors.yellow,
          child: Text("Hello"),
        ),
        leading: Text("Leading"),
        actions: [
          Icon(Icons.import_contacts),
          Icon(Icons.import_contacts),
          Icon(Icons.import_contacts)
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Row(
                children: [
                  calculatorButton("1", () {
                    print("1");
                  }),
                  calculatorButton("2", () {
                    print("1");
                  }),
                  calculatorButton("3", () {
                    print("3");
                  }),
                  calculatorButton("4", () {
                    print("1");
                  })
                ],
              ),
         CalculatorButton(buttonFunc: (){},buttonText: "1",)
            ],
          ),
        ),
      ),
    );
  }
}
