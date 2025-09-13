import 'package:flutter/material.dart';
import 'package:selvaraj_shanmugam/components.dart';

class LandingPageWeb extends StatefulWidget {
  const LandingPageWeb({super.key});

  @override
  State<LandingPageWeb> createState() => _LandingPageWebState();
}

class _LandingPageWebState extends State<LandingPageWeb> {
  @override
  Widget build(BuildContext context) {
    var heightDevice = MediaQuery.of(context).size.height;
    var widthDevice = MediaQuery.of(context).size.width;
    return Scaffold(
      drawer: DrawersWeb(),
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.0,
        iconTheme: IconThemeData(
          size: 25.0,
          color: Colors.black,
        ),
        title: TabsWebList(),
      ),
      body: ListView(
        children: [
          //First page
          SizedBox(
            height: heightDevice - 56,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                          color: Colors.tealAccent,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(20.0),
                            topRight: Radius.circular(20.0),
                            bottomRight: Radius.circular(20.0),
                          )),
                      padding:
                          EdgeInsets.symmetric(vertical: 10, horizontal: 20.0),
                      child: SansBold("Hello I'm", 15.0),
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    SansBold("Selvaraj Shanmugam", 45.0),
                    Sans("Data Engineer", 30.0),
                    SizedBox(
                      height: 15,
                    ),
                    Row(
                      children: [
                        Icon(Icons.email),
                        SizedBox(
                          width: 20,
                        ),
                        Sans("selvamsandeep@gmail.com", 15.0),
                      ],
                    ),
                    SizedBox(
                      height: 10.0,
                    ),
                    Row(
                      children: [
                        Icon(Icons.phone),
                        SizedBox(
                          width: 20,
                        ),
                        Sans("+91 854", 15.0),
                      ],
                    )
                  ],
                ),
                CircleAvatar(
                  radius: 147.0,
                  backgroundColor: Colors.tealAccent,
                  child: CircleAvatar(
                    radius: 143,
                    backgroundColor: Colors.black,
                    child: CircleAvatar(
                      radius: 140,
                      backgroundColor: Colors.white,
                      backgroundImage: AssetImage('assets/selva_circle.png'),
                    ),
                  ),
                ),
              ],
            ),
          ),
          //Second page
          SizedBox(
            height: heightDevice / 1.5,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  "assets/web.jpg",
                  height: heightDevice / 1.9,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SansBold("About me", 40),
                    SizedBox(height: 15),
                    Sans(
                        "Hello! I'm Selvaraj Shanmugam I specialize in the flutter development",
                        15),
                    Sans(
                        "I strive to ensure astounding performance with state of ",
                        15.0),
                    Sans(
                        "the art security for Android, Ios, Web, Mac, Linux and Windows",
                        15.0),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Skills("Flutter"),
                        SizedBox(
                          width: 7,
                        ),
                        Skills("Firebase"),
                        SizedBox(
                          width: 7,
                        ),
                        Skills("Android"),
                        SizedBox(
                          width: 7,
                        ),
                        Skills("Ios"),
                      ],
                    )
                  ],
                ),
              ],
            ),
          ),
          //Third section
          SizedBox(
            height: heightDevice / 1.3,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SansBold("What i do?", 40.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    AnimatedCard(
                      imagePath: "assets/webL.png",
                      text: "Web Development",
                      fit: BoxFit.contain,
                    ),
                    AnimatedCard(
                        imagePath: "assets/app.png",
                        text: "App Development",
                        reverse: true),
                    AnimatedCard(
                        imagePath: "assets/firebase.png",
                        text: "BackEnd Development"),
                    //WhatIdoCard("App Development", "assets/app.png"),
                    //WhatIdoCard("BackEnd Development", "assets/firebase.png"),
                  ],
                )
              ],
            ),
          ),
          //Forth Section
          SizedBox(height: 15.0),
          ContactFormWeb(),
          SizedBox(height: 20.0),
        ],
      ),
    );
  }
}
