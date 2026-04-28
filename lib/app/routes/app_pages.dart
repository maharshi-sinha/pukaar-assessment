import 'package:get/get.dart';
import 'app_routes.dart';
import '../modules/login/login_view.dart';
import '../modules/login/login_binding.dart';

import '../modules/root/root_view.dart';
import '../modules/root/root_binding.dart';

import '../modules/tracking/tracking_view.dart';
import '../modules/tracking/tracking_binding.dart';

class AppPages {
  AppPages._();

  static const initial = AppRoutes.login;

  static final routes = [
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: AppRoutes.root,
      page: () => const RootView(),
      binding: RootBinding(),
    ),
    GetPage(
      name: AppRoutes.tracking,
      page: () => const TrackingView(),
      binding: TrackingBinding(),
      transition: Transition.downToUp,
    ),
  ];
}
