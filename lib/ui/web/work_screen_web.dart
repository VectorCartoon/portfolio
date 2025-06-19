import 'package:flutter/material.dart';
import 'package:portfolio/route/routes.dart';
import 'package:portfolio/ui/web/widgets/tabs_web.dart';
import 'package:portfolio/ui/widgets/Sans.dart';
import 'package:portfolio/ui/widgets/SansBold.dart';
import 'package:portfolio/ui/widgets/animated_card.dart';
import 'package:portfolio/ui/widgets/components.dart';

class WorkScreenWeb extends StatelessWidget {
  const WorkScreenWeb({super.key});

  @override
  Widget build(BuildContext context) {
    var widthDevice = MediaQuery.of(context).size.width;
    return Scaffold(
      drawer: Drawer(
        backgroundColor: Colors.white,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 72.0,
              backgroundColor: Colors.tealAccent,
              child: CircleAvatar(
                radius: 70.0,
                backgroundColor: Colors.white,
                backgroundImage: AssetImage("assets/images/image.png"),
              ),
            ),
            SizedBox(height: 15.0),
            SansBold(text: "Dashatar", size: 30.0),
            SizedBox(height: 15.0),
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
      backgroundColor: Colors.white,
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return <Widget>[
            SliverAppBar(
              expandedHeight: 500.0,
              backgroundColor: Colors.white,
              iconTheme: IconThemeData(size: 25.0, color: Colors.black),
              flexibleSpace: FlexibleSpaceBar(
                background: Image.asset(
                  "assets/images/works.jpg",
                  fit: BoxFit.cover,
                  filterQuality: FilterQuality.high,
                ),
              ),
              title: Row(
                children: [
                  Spacer(flex: 3),
                  TabsWeb(title: "Home", route: Routes.home),
                  Spacer(),
                  TabsWeb(title: "About", route: Routes.about),
                  Spacer(),
                  TabsWeb(title: "Blog", route: Routes.blog),
                  Spacer(),
                  TabsWeb(title: "Contact", route: Routes.contact),
                  Spacer(),
                  TabsWeb(title: "Work", route: Routes.work),
                  Spacer(),
                ],
              ),
            ),
          ];
        },
        body: ListView(
          children: [
            Column(
              children: [
                SizedBox(height: 30.0),
                SansBold(text: "Works", size: 40.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    AnimatedCard(
                      imagePath: "assets/images/portfolio_screenshot.PNG",
                      height: 200.0,
                      width: 300.0,
                    ),
                    SizedBox(
                      width: widthDevice / 3,
                      child: Column(
                        children: [
                          SansBold(text: "Portfolio", size: 30.0),
                          SizedBox(height: 15.0),
                          Sans(
                            text:
                                "Deployed on Android, Ios and Web, the portforlio project was truly an achievement. I used Flutter to develop the beautiful and responsive UI and Firebase for the back-end.",
                            size: 15.0,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    SizedBox(
                      width: widthDevice / 3,
                      child: Column(
                        children: [
                          SansBold(text: "Launch Pad", size: 30.0),
                          SizedBox(height: 15.0),
                          Sans(
                            text:
                                "Deployed on Android, Ios and Web, the project was truly an achievement. I used Flutter to develop the beautiful and responsive UI.",
                            size: 15.0,
                          ),
                        ],
                      ),
                    ),
                    AnimatedCard(
                      imagePath: "assets/images/launch_pad.png",
                      height: 200.0,
                      width: 300.0,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
