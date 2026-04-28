import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/daily_log_model.dart';
import '../../data/services/api_service.dart';
import '../../data/services/storage_service.dart';
import '../dashboard/dashboard_controller.dart';
import '../history/history_controller.dart';

class TrackingController extends GetxController {
  final formKey = GlobalKey<FormState>();

  final stepsController = TextEditingController();
  final waterController = TextEditingController();
  final foodController = TextEditingController();

  final _apiService = Get.find<ApiService>();
  final _storageService = Get.find<StorageService>();

  final _isLoading = false.obs;
  bool get isLoading => _isLoading.value;

  final fetchedCalories = 0.obs;

  @override
  void onClose() {
    stepsController.dispose();
    waterController.dispose();
    foodController.dispose();
    super.onClose();
  }

  Future<void> fetchCaloriesForFood() async {
    final food = foodController.text;
    if (food.isEmpty) return;

    _isLoading.value = true;
    try {
      final calories = await _apiService.fetchCaloriesForFood(food);
      fetchedCalories.value = calories;
      Get.snackbar(
        'Calories Computed',
        'Estimated calories for $food: $calories kcal',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      _isLoading.value = false;
    }
  }

  Future<void> saveLog() async {
    if (!formKey.currentState!.validate()) return;

    _isLoading.value = true;

    await Future.delayed(const Duration(milliseconds: 800));

    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final steps = int.tryParse(stepsController.text) ?? 0;
    final water = int.tryParse(waterController.text) ?? 0;
    int calories = fetchedCalories.value;
    if (calories == 0) {
      calories = int.tryParse(foodController.text) ?? 200;
    }

    final log = DailyLogModel(
      id: id,
      date: DateTime.now(),
      steps: steps,
      waterGlasses: water,
      calories: calories,
    );

    _storageService.saveLog(log);

    if (Get.isRegistered<DashboardController>()) {
      Get.find<DashboardController>().loadTodayData();
    }
    if (Get.isRegistered<HistoryController>()) {
      Get.find<HistoryController>().loadHistory();
    }

    _isLoading.value = false;
    Get.back();
    Get.snackbar(
      'Success',
      'Daily activities logged successfully!',
      snackPosition: SnackPosition.TOP,
    );
  }
}
