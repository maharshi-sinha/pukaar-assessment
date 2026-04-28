import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/services/storage_service.dart';
import '../../core/utils/app_validators.dart';
import '../../routes/app_routes.dart';

class LoginController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final _storageService = Get.find<StorageService>();

  final _isLoading = false.obs;
  bool get isLoading => _isLoading.value;

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  String? validateEmail(String? value) => AppValidators.email(value);

  String? validatePassword(String? value) => AppValidators.password(value);

  Future<void> login() async {
    if (!formKey.currentState!.validate()) return;

    _isLoading.value = true;

    await Future.delayed(const Duration(seconds: 1));

    _isLoading.value = false;

    _storageService.setLoggedIn(true);

    Get.offAllNamed(AppRoutes.root);
  }
}
