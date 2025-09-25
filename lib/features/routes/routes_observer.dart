import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_pixabay_flutter_web_app/common/layouts/sidebar/sidebar_controller.dart';
import 'package:responsive_pixabay_flutter_web_app/features/routes/routes.dart';

class RoutesObserver extends GetObserver {
  @override
  void didPop(Route<dynamic>? route, Route<dynamic>? previousRoute) {
    final sideBarController = Get.put(SideBarController());

    if (previousRoute != null) {
      for (var routeName in Routes.sideBarMenuItems) {
        if (previousRoute.settings.name == routeName) {
          sideBarController.activeItem.value = routeName;
        }
      }
    }
  }
}
