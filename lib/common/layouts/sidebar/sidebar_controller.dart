import 'package:get/get.dart';
import 'package:responsive_pixabay_flutter_web_app/features/routes/routes.dart';
import 'package:responsive_pixabay_flutter_web_app/utils/device/device_utils.dart';

class SideBarController extends GetxController {
  final activeItem = Routes.dashboard.obs;
  final hoverItem = ''.obs;

  void changeActiveItem(String route) => activeItem.value = route;

  void changeHoverItem(String route) {
    if (!isActive(route)) hoverItem.value = route;
  }

  bool isActive(String route) => activeItem.value == route;
  bool isHovering(String route) => hoverItem.value == route;

  void menuOnTap(String route) {
    if (!isActive(route)) {
      changeActiveItem(route);

      if (SkiiveDeviceUtils.isMobileScreen(Get.context!)) Get.back();

      Get.toNamed(route);
    }
  }
}
