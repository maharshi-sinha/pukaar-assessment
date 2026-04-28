import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'tracking_controller.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/custom_text_field.dart';
import '../../core/utils/app_validators.dart';
import '../../core/theme/app_colors.dart';

class TrackingView extends GetView<TrackingController> {
  const TrackingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Activities')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Log Your Day',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Enter your activity details to keep track of your goals.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 32),

              CustomTextField(
                label: 'Steps Walked',
                hint: 'e.g., 5000',
                controller: controller.stepsController,
                keyboardType: TextInputType.number,
                validator: (val) =>
                    AppValidators.number(val, 'Please enter steps'),
              ),
              const SizedBox(height: 20),

              CustomTextField(
                label: 'Water Intake (Glasses)',
                hint: 'e.g., 8',
                controller: controller.waterController,
                keyboardType: TextInputType.number,
                validator: (val) =>
                    AppValidators.number(val, 'Please enter water amount'),
              ),
              const SizedBox(height: 20),

              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: CustomTextField(
                      label: 'Food Consumed (For Calories)',
                      hint: 'e.g., Apple, Pizza',
                      controller: controller.foodController,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Obx(
                    () => ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 16,
                        ),
                        backgroundColor: AppColors.primaryLight,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: controller.isLoading
                          ? null
                          : controller.fetchCaloriesForFood,
                      child: const Icon(Icons.search, color: Colors.white),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),
              Obx(
                () => controller.fetchedCalories.value > 0
                    ? Text(
                        'Estimated Calories: ${controller.fetchedCalories.value} kcal',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.caloriesRed,
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    : const SizedBox.shrink(),
              ),

              const SizedBox(height: 48),

              Obx(
                () => CustomButton(
                  label: 'Save Log',
                  isLoading: controller.isLoading,
                  onPressed: controller.saveLog,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
