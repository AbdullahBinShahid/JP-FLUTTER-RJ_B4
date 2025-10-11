import 'package:flutter/material.dart';

class BoxScreen extends StatefulWidget {
  BoxScreen({super.key});

  @override
  State<BoxScreen> createState() => _BoxScreenState();
}

class _BoxScreenState extends State<BoxScreen> {
  TextEditingController emailTextControl = TextEditingController();

  TextEditingController passwordTextControl = TextEditingController();
  bool passwordHide = true;
  hideunhidePassword() {
    setState(() {
      passwordHide = !passwordHide;
    });
  }

  loginFunc(String password, String email) {
    print(password);
    print(email);
    emailTextControl.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: emailTextControl,
                onChanged: (value) {
                  print("abcnasai ====== $value");
                },
              ),
              TextField(
                controller: passwordTextControl,
                obscureText: passwordHide,
                decoration: InputDecoration(
                    suffixIcon: IconButton(
                        onPressed: () {
                          hideunhidePassword();
                        },
                        icon: Icon(passwordHide
                            ? Icons.remove_red_eye
                            : Icons.read_more))),
              ),
              ElevatedButton(
                  onPressed: () {
                    loginFunc(passwordTextControl.text, emailTextControl.text);
                  },
                  child: Text("Login")),
              Container(
                // margin: EdgeInsets.all(20),
                width: MediaQuery.of(context).size.width * 0.6,
                height: MediaQuery.of(context).size.height * 0.1,
                color: Colors.red,
              ),
              // Wrap(children: [Container(
              //               // margin: EdgeInsets.all(20),
              //               width: MediaQuery.of(context).size.width*0.4,
              //               height:  MediaQuery.of(context).size.height*0.2,
              //               color: Colors.red,
              //             ),Container(
              //               // margin: EdgeInsets.all(20),
              //               width: MediaQuery.of(context).size.width*0.4,
              //               height:  MediaQuery.of(context).size.height*0.2,
              //               color: Colors.yellow,
              //             ),Container(
              //               // margin: EdgeInsets.all(20),
              //               width: MediaQuery.of(context).size.width*0.4,
              //               height:  MediaQuery.of(context).size.height*0.2,
              //               color: Colors.green,
              //             ),Container(
              //               // margin: EdgeInsets.all(20),
              //               width: MediaQuery.of(context).size.width*0.4,
              //               height:  MediaQuery.of(context).size.height*0.2,
              //               color: Colors.blue,
              //             ),Container(
              //               // margin: EdgeInsets.all(20),
              //               width: MediaQuery.of(context).size.width*0.4,
              //               height:  MediaQuery.of(context).size.height*0.2,
              //               color: Colors.orange,
              //             )],)
              Stack(
                clipBehavior: Clip.none,
                children: [
                  // Container(
                  //           // margin: EdgeInsets.all(20),
                  //           width: MediaQuery.of(context).size.width*0.4,
                  //           height:  MediaQuery.of(context).size.height*0.3,
                  //           color: Colors.red,
                  //         ),Container(
                  //           // margin: EdgeInsets.all(20),
                  //           width: MediaQuery.of(context).size.width*0.38,
                  //           height:  MediaQuery.of(context).size.height*0.2,
                  //           color: Colors.yellow,
                  //         ),Container(
                  //           // margin: EdgeInsets.all(20),
                  //           width: MediaQuery.of(context).size.width*0.35,
                  //           height:  MediaQuery.of(context).size.height*0.18,
                  //           color: Colors.green,
                  //         ),Container(
                  //           // margin: EdgeInsets.all(20),
                  //           width: MediaQuery.of(context).size.width*0.3,
                  //           height:  MediaQuery.of(context).size.height*0.15,
                  //           color: Colors.blue,
                  //         ),
                  Positioned(
                    bottom: -15,
                    right: -15,
                    child: CircleAvatar(
                      // margin: EdgeInsets.all(20),
                      child: Text("5"),
                      backgroundColor: Colors.orange,
                    ),
                  ),
                  Icon(
                    Icons.shopping_basket,
                    size: 70,
                  ),
                ],
              ),
SizedBox(height: 20,),
              Container(height: 20,
                child: ListView.builder(
                    // physics: NeverScrollableScrollPhysics(),
                    // shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemCount: 50,
                    itemBuilder: (context, index) {
                      return CircleAvatar(backgroundColor: Colors.green,);
                    }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
