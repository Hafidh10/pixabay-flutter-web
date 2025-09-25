import 'package:flutter/material.dart';
import 'package:responsive_pixabay_flutter_web_app/common/layouts/templates/site_layout.dart';
import 'package:responsive_pixabay_flutter_web_app/common/widgets/responsive/screens/dashboard/dashboard_desktop.dart';
import 'package:responsive_pixabay_flutter_web_app/common/widgets/responsive/screens/dashboard/dashboard_mobile.dart';
import 'package:responsive_pixabay_flutter_web_app/common/widgets/responsive/screens/dashboard/dashboard_tablet.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SiteTemplate(
      desktop: const DashboardDesktop(),
      tablet: const DashboardTablet(),
      mobile: const DashboardMobile(),
    );
  }
}
