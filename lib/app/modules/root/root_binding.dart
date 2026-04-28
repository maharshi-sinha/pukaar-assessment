import 'package:get/get.dart';
import 'root_controller.dart';
import '../dashboard/dashboard_controller.dart';
import '../history/history_controller.dart';

class RootBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RootController>(() => RootController());
    Get.lazyPut<DashboardController>(() => DashboardController());
    Get.lazyPut<HistoryController>(() => HistoryController());
  }
}
