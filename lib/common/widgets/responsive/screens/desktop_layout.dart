import 'package:flutter/material.dart';
import 'package:responsive_pixabay_flutter_web_app/common/layouts/headers/header.dart';
import 'package:responsive_pixabay_flutter_web_app/common/layouts/sidebar/sidebar.dart';
import 'package:responsive_pixabay_flutter_web_app/utils/theme/constantThemes/rounded_container.dart';

class DesktopLayout extends StatelessWidget {
  DesktopLayout({super.key, this.body});

  final Widget? body;

  final List<String> trendingImages = const [
    'https://images.unsplash.com/photo-1506744038136-46273834b3fb',
    'https://images.unsplash.com/photo-1465101046530-73398c7f28ca',
    'https://images.unsplash.com/photo-1519125323398-675f0ddb6308',
    'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e',
    'https://images.unsplash.com/photo-1519985176271-adb1088fa94c',
    'https://images.unsplash.com/photo-1500534314209-a25ddb2bd429',
    'https://images.unsplash.com/photo-1465101178521-c1a9136a3b99',
    'https://images.unsplash.com/photo-1519125323398-675f0ddb6308',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          const Expanded(child: AppSideBar()),
          Expanded(
              flex: 5,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // HEADER
                    AppHeader(),

                    // BODY
                    body ?? Container(),
                  ],
                ),
              ))
        ],
      ),
    );
  }
}
