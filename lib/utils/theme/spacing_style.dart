import 'package:flutter/material.dart';
import 'package:responsive_pixabay_flutter_web_app/utils/size/size.dart';

class AppSpacingStyle {
  static const EdgeInsetsGeometry paddingWithAppBarHeight = EdgeInsets.only(
    top: ScreenSize.appBarHeight,
    left: ScreenSize.defaultSpace,
    bottom: ScreenSize.defaultSpace,
    right: ScreenSize.defaultSpace,
  );
}
