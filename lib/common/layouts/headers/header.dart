import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:responsive_pixabay_flutter_web_app/utils/device/device_utils.dart';
import 'package:responsive_pixabay_flutter_web_app/utils/size/size.dart';
import 'package:responsive_pixabay_flutter_web_app/utils/theme/constantThemes/colors.dart';
import 'package:responsive_pixabay_flutter_web_app/utils/theme/constantThemes/rounded_image.dart';

class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  const AppHeader({super.key, this.scaffoldKey});

  final GlobalKey<ScaffoldState>? scaffoldKey;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: SkiiveColors.white,
        border:
            Border(bottom: BorderSide(color: SkiiveColors.grey, width: 1.0)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
      child: AppBar(
        // Mobile Menu
        leading: !SkiiveDeviceUtils.isDesktopScreen(context)
            ? IconButton(
                onPressed: () => scaffoldKey?.currentState?.openDrawer(),
                icon: const Icon(Iconsax.menu))
            : null,
        title: SkiiveDeviceUtils.isDesktopScreen(context)
            ? SizedBox(
                width: 300,
                child: TextFormField(
                  decoration: const InputDecoration(
                      prefixIcon: Icon(Iconsax.search_normal),
                      hintText: 'Search here...'),
                ),
              )
            : null,
        actions: [
          // Search Icon on Mobile
          if (!SkiiveDeviceUtils.isDesktopScreen(context))
            IconButton(
                onPressed: () {},
                icon: const Icon(
                  Iconsax.search_normal,
                )),
          IconButton(onPressed: () {}, icon: const Icon(Iconsax.notification)),
          const SizedBox(width: ScreenSize.spaceBtwItems / 2),

          // User
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const AppRoundedImage(
                imageType: ImageType.asset,
                width: 40,
                height: 40,
                padding: 2,
                image: "assets/images/Profile.png",
              ),
              const SizedBox(width: 8),
              // Name and Email
              if (!SkiiveDeviceUtils.isMobileScreen(context))
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Hafidh Marjan",
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    Text(
                      "hafidhmarjan10@gmail.com",
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                  ],
                )
            ],
          )
        ],
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize =>
      Size.fromHeight(SkiiveDeviceUtils.getAppBarHeight() + 15);
}
