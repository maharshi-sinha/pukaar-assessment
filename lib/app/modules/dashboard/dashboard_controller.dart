import 'package:get/get.dart';
import '../../data/services/storage_service.dart';

class DashboardController extends GetxController {
  final _storageService = Get.find<StorageService>();

  final totalSteps = 0.obs;
  final totalWater = 0.obs;
  final totalCalories = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadTodayData();
  }

  void loadTodayData() {
    final logs = _storageService.getLogs();
    final now = DateTime.now();

    // Filter logs for the current day exactly
    final todayLogs = logs.where((e) =>
        e.date.year == now.year &&
        e.date.month == now.month &&
        e.date.day == now.day);

    int steps = 0;
    int water = 0;
    int calories = 0;

    // Sum up all entries for the day organically
    for (var log in todayLogs) {
      steps += log.steps;
      water += log.waterGlasses;
      calories += log.calories;
    }

    totalSteps.value = steps;
    totalWater.value = water;
    totalCalories.value = calories;
  }
}
