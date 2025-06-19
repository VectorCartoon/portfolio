import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:portfolio/route/routes.dart';
import 'package:portfolio/ui/mobile/about_screen_mobile.dart';
import 'package:portfolio/ui/mobile/blog_screen_mobile.dart';
import 'package:portfolio/ui/mobile/contact_screen_mobile.dart';
import 'package:portfolio/ui/mobile/home_screen_mobile.dart';
import 'package:portfolio/ui/mobile/work_screen_mobile.dart';
import 'package:portfolio/ui/web/about_screen_web.dart';
import 'package:portfolio/ui/web/blog_screen_web.dart';
import 'package:portfolio/ui/web/contact_screen_web.dart';
import 'package:portfolio/ui/web/home_screen_web.dart';
import 'package:portfolio/ui/web/work_screen_web.dart';

final GoRouter router = GoRouter(
  initialLocation: Routes.home,
  routes: [
    GoRoute(
      path: Routes.home,
      builder: (BuildContext context, GoRouterState state) {
        return CustomLayoutBuilder(
          web: HomeScreenWeb(),
          mobile: HomeScreenMobile(),
        );
      },
    ),
    GoRoute(
      path: Routes.about,
      builder: (context, state) {
        return CustomLayoutBuilder(
          web: AboutScreenWeb(),
          mobile: AboutScreenMobile(),
        );
      },
    ),
    GoRoute(
      path: Routes.blog,
      builder: (context, state) {
        return CustomLayoutBuilder(
          web: BlogScreenWeb(),
          mobile: BlogScreenMobile(),
        );
      },
    ),
    GoRoute(
      path: Routes.contact,
      builder: (context, state) {
        return CustomLayoutBuilder(
          web: ContactScreenWeb(),
          mobile: ContactScreenMobile(),
        );
      },
    ),
    GoRoute(
      path: Routes.work,
      builder: (context, state) {
        return CustomLayoutBuilder(
          web: WorkScreenWeb(),
          mobile: WorkScreenMobile(),
        );
      },
    ),
  ],
);

class CustomLayoutBuilder extends StatelessWidget {
  final Widget web;
  final Widget mobile;
  const CustomLayoutBuilder({
    super.key,
    required this.web,
    required this.mobile,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 600) {
          return web;
        } else {
          return mobile;
        }
      },
    );
  }
}
