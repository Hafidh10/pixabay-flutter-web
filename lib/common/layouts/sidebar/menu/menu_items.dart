import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_pixabay_flutter_web_app/common/layouts/sidebar/sidebar_controller.dart';
import 'package:responsive_pixabay_flutter_web_app/utils/size/size.dart';
import 'package:responsive_pixabay_flutter_web_app/utils/theme/constantThemes/colors.dart';

class MenuItems extends StatelessWidget {
  const MenuItems(
      {super.key,
      required this.route,
      required this.icon,
      required this.itemName});

  final String route;
  final IconData icon;
  final String itemName;

  @override
  Widget build(BuildContext context) {
    final menuController = Get.put(SideBarController());

    return InkWell(
      onTap: () => menuController.menuOnTap(route),
      onHover: (hovering) => hovering
          ? menuController.changeHoverItem(route)
          : menuController.changeHoverItem(""),
      child: Obx(
        () => Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Container(
            decoration: BoxDecoration(
              color: menuController.isHovering(route) ||
                      menuController.isActive(route)
                  ? SkiiveColors.primary
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                      left: ScreenSize.lg,
                      top: 7,
                      bottom: 7,
                      right: ScreenSize.md),
                  child: menuController.isActive(route)
                      ? Icon(icon, size: 22, color: Colors.white)
                      : Icon(icon,
                          size: 22,
                          color: menuController.isHovering(route)
                              ? Colors.white
                              : SkiiveColors.darkGrey),
                ),
                if (menuController.isHovering(route) ||
                    menuController.isActive(route))
                  Flexible(
                      child: Text(
                    itemName,
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium!
                        .apply(color: Colors.white),
                  ))
                else
                  Text(
                    itemName,
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium!
                        .apply(color: SkiiveColors.darkGrey),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
