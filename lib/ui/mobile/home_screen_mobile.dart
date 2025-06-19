import 'package:flutter/material.dart';
import 'package:portfolio/route/routes.dart';
import 'package:portfolio/ui/mobile/widgets/contact_form_mobile.dart';
import 'package:portfolio/ui/widgets/Sans.dart';
import 'package:portfolio/ui/widgets/SansBold.dart';
import 'package:portfolio/ui/widgets/animated_card.dart';

import '../widgets/components.dart';
import 'widgets/tabs_mobile.dart';

class HomeScreenMobile extends StatelessWidget {
  const HomeScreenMobile({super.key});

  @override
  Widget build(BuildContext context) {
    // var widthDevice = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        extendBodyBehindAppBar: true,
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0.0,
          iconTheme: IconThemeData(size: 35.0, color: Colors.black),
        ),
        endDrawer: Drawer(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              DrawerHeader(
                padding: EdgeInsets.only(bottom: 20.0),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(width: 2.0, color: Colors.black),
                  ),
                  child: Image.asset(
                    'assets/images/profile2-circle.png',
                    filterQuality: FilterQuality.high,
                  ),
                ),
              ),
              TabsMobile(text: "Home", route: Routes.home),
              SizedBox(height: 20.0),
              TabsMobile(text: "About", route: Routes.about),
              SizedBox(height: 20.0),
              TabsMobile(text: "Blog", route: Routes.blog),
              SizedBox(height: 20.0),
              TabsMobile(text: "Contact", route: Routes.contact),
              SizedBox(height: 20.0),
              TabsMobile(text: "Works", route: Routes.work),
              SizedBox(height: 40.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  urlLauncher(
                    "assets/images/instagram.svg",
                    "https://instagram.com",
                  ),
                  urlLauncher("assets/images/twitter.svg", "https://x.com"),
                  urlLauncher("assets/images/github.svg", "https://github.com"),
                ],
              ),
            ],
          ),
        ),
        body: ListView(
          children: [
            //Intro, First section
            //
            CircleAvatar(
              radius: 117.0,
              backgroundColor: Colors.tealAccent,
              child: CircleAvatar(
                radius: 110.0,
                backgroundColor: Colors.white,
                backgroundImage: AssetImage("assets/images/image-circle.png"),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 25.0),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.tealAccent,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(20.0),
                            topRight: Radius.circular(20.0),
                            bottomRight: Radius.circular(20.0),
                          ),
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: 10.0,
                          horizontal: 20.0,
                        ),
                        child: SansBold(text: "Hello, I'm", size: 15),
                      ),
                      SansBold(text: "Dashatar", size: 40.0),
                      Sans(text: 'Flutter developer', size: 20.0),
                    ],
                  ),
                  SizedBox(height: 15.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Wrap(
                        direction: Axis.vertical,
                        spacing: 3.0,
                        children: [
                          Icon(Icons.email),
                          Icon(Icons.call),
                          Icon(Icons.location_pin),
                        ],
                      ),
                      SizedBox(width: 40.0),
                      Wrap(
                        direction: Axis.vertical,
                        spacing: 3.0,
                        children: [
                          Sans(text: "dash@gmail.com", size: 15.0),
                          Sans(text: "+959 000 000 000", size: 15.0),
                          Sans(text: "Flutter @ Dart", size: 15.0),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 90.0),

            //About me, Second section
            //
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SansBold(text: "About me", size: 35.0),
                  Sans(
                    text:
                        "Hello, I'm myname I specialize in flutter development",
                    size: 15.0,
                  ),
                  Sans(
                    text:
                        "I strive to ensure astounding performance with state of",
                    size: 15.0,
                  ),
                  Sans(
                    text:
                        "the art security for Android, Ios, Web, Mac, Linux and Windows",
                    size: 15.0,
                  ),
                  SizedBox(height: 10.0),
                  Wrap(
                    spacing: 7.0,
                    runSpacing: 7.0,
                    children: [
                      tealContainer("Flutter"),
                      tealContainer("Firebase"),
                      tealContainer("Android"),
                      tealContainer("IOS"),
                      tealContainer("Windows"),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 60.0),

            //Third section, What I do?
            //
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SansBold(text: "What I do?", size: 35),
                AnimatedCard(
                  imagePath: "assets/images/webL.png",
                  text: "Web development",
                  width: 300.0,
                ),
                SizedBox(height: 35.0),
                AnimatedCard(
                  imagePath: "assets/images/app.png",
                  text: "App development",
                  fit: BoxFit.contain,
                  reverse: true,
                  width: 300.0,
                ),
                SizedBox(height: 35.0),
                AnimatedCard(
                  imagePath: "assets/images/firebase.png",
                  text: "Back-end development",
                  width: 300.0,
                ),
                SizedBox(height: 60),

                //Contact, Four section
                ContactFormMobile(),
              ],
            ),
            SizedBox(height: 20.0),
          ],
        ),
      ),
    );
  }
}
