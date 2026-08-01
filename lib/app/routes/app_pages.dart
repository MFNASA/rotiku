import 'package:get/get.dart';

import '../../modules/home/views/home_view.dart';
import '../../modules/login/views/login_view.dart';
import '../../modules/splash/views/splash_view.dart';
import 'app_routes.dart';
import '../../modules/detail/views/detail_view.dart';
import '../../modules/navigation/views/navigation_view.dart';

class AppPages {
  static final pages = [
    GetPage(name: Routes.splash, page: () => const SplashView()),
    GetPage(name: Routes.login, page: () => const LoginView()),
    GetPage(name: Routes.home, page: () => const HomeView()),
    GetPage(name: Routes.detail, page: () => DetailView()),
    GetPage(name: Routes.navigation, page: () => NavigationView()),
  ];
}
