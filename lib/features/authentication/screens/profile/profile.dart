import 'package:flutter/material.dart';
import 'package:responsive_pixabay_flutter_web_app/common/layouts/templates/site_layout.dart';
import 'package:responsive_pixabay_flutter_web_app/common/widgets/responsive/screens/profile/profile_desktop_tablet.dart';
import 'package:responsive_pixabay_flutter_web_app/common/widgets/responsive/screens/profile/profile_mobile.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SiteTemplate(
      useLayout: false,
      desktop: const ProfileDesktopTablet(),
      mobile: const ProfileMobile(),
    );
  }
}
