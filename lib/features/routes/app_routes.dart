import 'package:get/get.dart';
import 'package:responsive_pixabay_flutter_web_app/app.dart';
import 'package:responsive_pixabay_flutter_web_app/common/widgets/responsive/screens/dashboard/dashboard.dart';
import 'package:responsive_pixabay_flutter_web_app/features/authentication/screens/profile/profile.dart';
import 'package:responsive_pixabay_flutter_web_app/features/routes/routes.dart';

class AppRoute {
  static final List<GetPage> pages = [
    GetPage(name: Routes.dashboard, page: () => const DashboardScreen()),
    GetPage(name: Routes.profile, page: () => const ProfileScreen()),
  ];
}
