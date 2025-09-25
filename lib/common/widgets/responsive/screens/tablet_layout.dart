import 'package:flutter/material.dart';
import 'package:responsive_pixabay_flutter_web_app/common/layouts/headers/header.dart';
import 'package:responsive_pixabay_flutter_web_app/common/layouts/sidebar/sidebar.dart';

class TabletLayout extends StatelessWidget {
  TabletLayout({super.key, this.body});

  final Widget? body;

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      drawer: const AppSideBar(),
      appBar: AppHeader(
        scaffoldKey: scaffoldKey,
      ),
      body: body ?? const SizedBox(),
    );
  }
}
