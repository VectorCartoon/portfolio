import 'package:flutter/material.dart';
import 'package:portfolio/route/routes.dart';
import 'package:portfolio/ui/web/widgets/contact_form_web.dart';
import 'package:portfolio/ui/web/widgets/tabs_web.dart';
import 'package:portfolio/ui/widgets/SansBold.dart';
import 'package:portfolio/ui/widgets/components.dart';

class ContactScreenWeb extends StatelessWidget {
  const ContactScreenWeb({super.key});

  @override
  Widget build(BuildContext context) {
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
                  "assets/images/contact_image.jpg",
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
        body: SingleChildScrollView(child: ContactFormWeb()),
      ),
    );
  }
}
