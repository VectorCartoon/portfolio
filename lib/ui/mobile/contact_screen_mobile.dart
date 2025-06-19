import 'package:flutter/material.dart';
import 'package:portfolio/route/routes.dart';
import 'package:portfolio/ui/mobile/widgets/contact_form_mobile.dart';
import 'package:portfolio/ui/mobile/widgets/tabs_mobile.dart';
import 'package:portfolio/ui/widgets/components.dart';

class ContactScreenMobile extends StatelessWidget {
  const ContactScreenMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                  "assets/images/contact_image.jpg",
                  fit: BoxFit.cover,
                  filterQuality: FilterQuality.high,
                ),
              ),
            ),
          ];
        },
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(vertical: 25.0),
          child: ContactFormMobile(),
        ),
      ),
    );
  }
}
