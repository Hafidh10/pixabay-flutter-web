import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:responsive_pixabay_flutter_web_app/common/layouts/sidebar/menu/menu_items.dart';
import 'package:responsive_pixabay_flutter_web_app/features/routes/routes.dart';
import 'package:responsive_pixabay_flutter_web_app/utils/size/size.dart';
import 'package:responsive_pixabay_flutter_web_app/utils/theme/constantThemes/circular_image.dart';
import 'package:responsive_pixabay_flutter_web_app/utils/theme/constantThemes/colors.dart';

class AppSideBar extends StatelessWidget {
  const AppSideBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      shape: const BeveledRectangleBorder(),
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(
            right: BorderSide(
              color: SkiiveColors.grey,
              width: 1,
            ),
          ),
        ),
        child: SingleChildScrollView(
            child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 10.0),
              child: AppCircularImage(
                width: 70,
                height: 70,
                image: 'assets/images/pixabay-logo-png-transparent.png',
                backgroundColor: Colors.transparent,
              ),
            ),
            const SizedBox(height: ScreenSize.spaceBtwSections),
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'MENU',
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall!
                        .apply(letterSpacingDelta: 1.2),
                  ),

                  // Menu Items
                  MenuItems(
                      route: Routes.dashboard,
                      icon: Iconsax.status,
                      itemName: 'Dashboard'),
                  MenuItems(
                      route: Routes.gallery,
                      icon: Iconsax.gallery,
                      itemName: 'Gallery'),
                  MenuItems(
                      route: Routes.profile,
                      icon: Iconsax.user,
                      itemName: 'Profile'),
                ],
              ),
            ),
          ],
        )),
      ),
    );
  }
}
