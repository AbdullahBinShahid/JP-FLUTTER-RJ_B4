import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController emailTextControl = TextEditingController();

  TextEditingController passwordTextControl = TextEditingController();

  bool ispasswordHide = true;

  hideUnhidePassword() {
    setState(() {
      ispasswordHide = !ispasswordHide;
    });
  }

  loginFunc() {
    print(emailTextControl.text);
    print(passwordTextControl.text);
    emailTextControl.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              decoration: InputDecoration(hintText: "Email"),
              controller: emailTextControl,
              onChanged: (value) {
                print("Getting On change Email $value");
              },
            ),
            Container(
              color: Colors.red,
              child: TextField(
                controller: passwordTextControl,
                decoration: InputDecoration(
                    border: null,
                    suffixIcon: IconButton(
                        onPressed: () {
                          hideUnhidePassword();
                        },
                        icon: Icon(ispasswordHide
                            ? Icons.remove_red_eye
                            : Icons.swap_horiz_rounded))),
                obscureText: ispasswordHide,
              ),
            ),
            ElevatedButton(
                onPressed: () {
                  loginFunc();
                },
                child: Text("Login")),
            // Wrap(
            //   children: [
            //     Container(
            //       color: Colors.red,
            //       width: 100,
            //       height: 100,
            //     ),
            //     Container(
            //       color: Colors.yellow,
            //       width: 100,
            //       height: 100,
            //     ),
            //     Container(
            //       color: Colors.blue,
            //       width: 100,
            //       height: 100,
            //     ),
            //     Container(
            //       color: Colors.orange,
            //       width: 100,
            //       height: 100,
            //     ), Container(
            //       color: Colors.brown,
            //       width: 100,
            //       height: 100,
            //     ),
            //   ],
            // ),
            //  Container(
            //       color: Colors.green,
            //       width: MediaQuery.of(context).size.width*0.1,
            //       height:  MediaQuery.of(context).size.height*0.2,
            //     ),
            // Stack(
            //   clipBehavior: Clip.none,
            //   alignment: Alignment.bottomLeft,
            //   children: [
            //     // Container(
            //     //   color: Colors.red,
            //     //   width: 100,
            //     //   height: 100,
            //     // ),
            //     // Container(
            //     //   color: Colors.yellow,
            //     //   width: 60,
            //     //   height: 60,
            //     // ),
            //     // Container(
            //     //   color: Colors.blue,
            //     //   width: 50,
            //     //   height: 50,
            //     // ),
            //     // Container(
            //     //   color: Colors.orange,
            //     //   width: 40,
            //     //   height: 40,
            //     // ),
            //     CircleAvatar(
            //       child: Icon(
            //         Icons.shopping_basket,
            //         size: 50,
            //       ),
            //       radius: 50,
            //     ),
            //     Positioned(
            //       bottom: -10,
            //       right: -10,
            //       child: CircleAvatar(
            //         backgroundColor: Colors.red,
            //         child: Text("5"),
            //       ),
            //     ),
            //   ],
            // ),
            // Expanded(
            //   child: 
              ListView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                  // scrollDirection: Axis.horizontal,
                  itemCount: 500,
                  itemBuilder: (context, index) {
                    return CircleAvatar();
                  }),
            // )
          ],
        ),
      ),
    );
  }
}
