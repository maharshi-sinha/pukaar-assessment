import 'package:get/get.dart';

class ApiService extends GetxService {
  Future<ApiService> init() async {
    return this;
  }

  Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 2));
    if (email.isNotEmpty && password.length >= 6) {
      return true;
    }
    return false;
  }

  Future<int> fetchCaloriesForFood(String foodItem) async {
    await Future.delayed(const Duration(milliseconds: 1500));

    final mockDb = {
      'apple': 95,
      'banana': 105,
      'pizza': 285,
      'burger': 354,
      'salad': 150,
      'egg': 78,
    };

    final key = foodItem.toLowerCase().trim();
    if (mockDb.containsKey(key)) {
      return mockDb[key]!;
    }
    return 200;
  }
}
