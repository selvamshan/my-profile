import 'package:flutter/material.dart';

import '../components.dart';

class AboutMobile extends StatefulWidget {
  const AboutMobile({super.key});

  @override
  State<AboutMobile> createState() => _AboutMobileState();
}

class _AboutMobileState extends State<AboutMobile> {
  @override
  Widget build(BuildContext context) {
    //return SafeArea(
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.white,
      endDrawer: DrawersMobile(),
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxScrolled) {
          return <Widget>[
            SliverAppBar(
              expandedHeight: 235.0,
              backgroundColor: Colors.white,
              iconTheme: IconThemeData(size: 25.0, color: Colors.black),
              flexibleSpace: FlexibleSpaceBar(
                background: CircleAvatar(
                  radius: 117.0,
                  backgroundColor: Colors.tealAccent,
                  child: CircleAvatar(
                    radius: 113.0,
                    backgroundColor: Colors.black,
                    child: CircleAvatar(
                      radius: 110.0,
                      backgroundColor: Colors.white,
                      child: Image.asset(
                        'assets/selva_circle.png',
                        filterQuality: FilterQuality.high,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ];
        },
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(vertical: 25.0),
          child: Wrap(
            runSpacing: 20.0,
            spacing: 20.0,
            alignment: WrapAlignment.center,
            children: [
              Column(
                // Intro, First section
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SansBold("About me", 35.0),
                  Sans(
                      "Hello! I'm Selvaraj Shanmugam I specialize in the flutter development",
                      15.0),
                  Sans(
                      "I strive to ensure astounding performance with state of ",
                      15.0),
                  Sans(
                      "the art security for Android, Ios, Web, Mac, Linux and Windows",
                      15.0),
                  Wrap(
                    spacing: 7.0,
                    runSpacing: 7.0,
                    children: [
                      Skills("Flutter"),
                      SizedBox(width: 7),
                      Skills("Firebase"),
                      SizedBox(width: 7),
                      Skills("Android"),
                      SizedBox(width: 7),
                    ],
                  )
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  AnimatedCard(
                    imagePath: "assets/webL.png",
                    width: 200.0,
                  ),
                  SizedBox(height: 30.0),
                  SansBold("Web Development", 20.0),
                  SizedBox(height: 40.0),
                ],
              ),
              Sans(
                  "I'm here to build your presence online with state of the art web app ",
                  15.0),
              SizedBox(height: 20.0),
              // App development, Third section
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  AnimatedCard(
                    imagePath: "assets/app.png",
                    width: 200.0,
                    reverse: true,
                  ),
                  SizedBox(height: 30.0),
                  SansBold("App Development", 20.0),
                  SizedBox(height: 40.0),
                ],
              ),
              Sans(
                  "Do you need a high-performance, responsive and beautiful app? Don't worry, I've got you covered,",
                  15.0),
              SizedBox(height: 30.0),

              // Backend development, Forth section
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  AnimatedCard(
                    imagePath: "assets/firebase.png",
                    width: 200.0,
                  ),
                  SizedBox(height: 30.0),
                  SansBold("Back-end Development", 20.0),
                  SizedBox(height: 40.0),
                ],
              ),
              Sans(
                  "Do you want your back-end to be highly scalable and secure? Let's have a conversation on how I can help you with that. ",
                  15.0),
              SizedBox(height: 30.0),
            ],
          ),
        ),
      ),
    );
  }
}
