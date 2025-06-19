import 'package:flutter/material.dart';
import 'package:portfolio/provider/blog_notifier.dart';
import 'package:portfolio/route/routes.dart';
import 'package:portfolio/ui/mobile/widgets/tabs_mobile.dart';
import 'package:portfolio/ui/widgets/abel_custom.dart';
import 'package:portfolio/ui/widgets/blog_post.dart';
import 'package:portfolio/ui/widgets/components.dart';
import 'package:provider/provider.dart';

class BlogScreenMobile extends StatelessWidget {
  const BlogScreenMobile({super.key});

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
                  centerTitle: true,
                  title: Container(
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(3.0),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 4.0),
                    child: AbelCustom(
                      text: "Welcome to my blog",
                      size: 24.0,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  background: Image.asset(
                    "assets/images/blog.png",
                    fit: BoxFit.cover,
                    filterQuality: FilterQuality.high,
                  ),
                ),
              ),
            ];
          },
          body: Consumer<BlogNotifier>(
            builder: (context, blogProvider, child) {
              if (blogProvider.isLoading && blogProvider.articles.isEmpty) {
                return Center(child: CircularProgressIndicator());
              }

              if (blogProvider.errorMessage != null) {
                return Center(
                  child: Text('Error: ${blogProvider.errorMessage}'),
                );
              }

              if (blogProvider.articles.isEmpty) {
                return Center(child: Text('No articles found.'));
              }

              return ListView.builder(
                itemCount: blogProvider.articles.length,
                itemBuilder: (BuildContext context, int index) {
                  final article = blogProvider.articles[index];
                  return BlogPost(
                    title: article.title,
                    body: article.body,
                    left: 20.0,
                    right: 20.0,
                    top: 30.0,
                    padding: 10.0,
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
