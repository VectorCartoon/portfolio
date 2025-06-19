import 'package:flutter/material.dart';
import 'package:portfolio/route/routes.dart';
import 'package:portfolio/ui/mobile/widgets/tabs_mobile.dart';
import 'package:portfolio/ui/widgets/Sans.dart';
import 'package:portfolio/ui/widgets/SansBold.dart';
import 'package:portfolio/ui/widgets/animated_card.dart';
import 'package:portfolio/ui/widgets/components.dart';

class WorkScreenMobile extends StatelessWidget {
  const WorkScreenMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        extendBodyBehindAppBar: true,
        backgroundColor: Colors.white,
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
        body: NestedScrollView(
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return <Widget>[
              SliverAppBar(
                expandedHeight: 400.0,
                backgroundColor: Colors.white,
                iconTheme: IconThemeData(size: 35.0, color: Colors.black),
                flexibleSpace: FlexibleSpaceBar(
                  background: Image.asset(
                    "assets/images/works.jpg",
                    fit: BoxFit.cover,
                    filterQuality: FilterQuality.high,
                  ),
                ),
              ),
            ];
          },
          body: ListView( 
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 20.0),
                  SansBold(text: "Works", size: 35.0),
                  SizedBox(height: 20.0),
                  AnimatedCard(
                    imagePath: "assets/images/portfolio_screenshot.PNG",
                    fit: BoxFit.contain,
                    height: 150.0,
                    width: 300.0,
                  ),
                  SizedBox(height: 30.0),
                  SansBold(text: "Portfolio", size: 20.0),
                  SizedBox(height: 10.0),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Sans(
                      text:
                          "Deployed on Android, Ios and Web, the portforlio project was truly an achievement. I used Flutter to develop the beautiful and responsive UI and Firebase for the back-end.",
                      size: 15.0,
                    ),
                  ),
                  SizedBox(height: 20.0),
                  AnimatedCard(
                    imagePath: "assets/images/launch_pad.png",
                    fit: BoxFit.contain,
                    height: 150.0,
                    width: 300.0,
                  ),
                  SizedBox(height: 30.0),
                  SansBold(text: "LaunchPad", size: 20.0),
                  SizedBox(height: 10.0),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Sans(
                      text:
                          "LaunchPad application using Flutter (Provider)",
                      size: 15.0,
                    ),
                  ),
                  SizedBox(height: 20.0),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
