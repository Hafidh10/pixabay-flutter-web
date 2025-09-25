import 'package:flutter/material.dart';
import 'package:responsive_pixabay_flutter_web_app/utils/size/size.dart';

class ResponsiveWidget extends StatelessWidget {
  const ResponsiveWidget(
      {super.key,
      required this.desktop,
      required this.tablet,
      required this.mobile});

  final Widget mobile;
  final Widget tablet;
  final Widget desktop;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (_, constraints) {
      if (constraints.maxWidth >= ScreenSize.desktopScreenSize) {
        return desktop;
      } else if (constraints.maxWidth < ScreenSize.desktopScreenSize &&
          constraints.maxWidth >= ScreenSize.tabletScreenSize) {
        return tablet;
      } else {
        return mobile;
      }
    });
  }
}
