import 'package:get/get.dart';

class AppValidators {
  AppValidators._();

  static String? email(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email';
    }
    if (!GetUtils.isEmail(value)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  static String? number(String? value, String emptyMessage) {
    if (value == null || value.isEmpty) {
      return emptyMessage;
    }
    final parsed = int.tryParse(value);
    if (parsed == null) {
      return 'Must be a valid number';
    }
    if (parsed < 0) {
      return 'Cannot be negative';
    }
    return null;
  }

  static String? optionalNumber(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }
    final parsed = int.tryParse(value);
    if (parsed == null) {
      return 'Must be a valid number';
    }
    if (parsed < 0) {
      return 'Cannot be negative';
    }
    return null;
  }
}
