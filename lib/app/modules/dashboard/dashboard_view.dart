import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dashboard_controller.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/metric_card.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Your Daily Summary',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            Obx(() => Column(
                  children: [
                    MetricCard(
                      title: 'Steps Taken',
                      currentValue: controller.totalSteps.value,
                      maxValue: 10000,
                      unit: 'steps',
                      icon: Icons.directions_walk_rounded,
                      color: AppColors.stepsOrange,
                    ),
                    const SizedBox(height: 16),
                    MetricCard(
                      title: 'Water Intake',
                      currentValue: controller.totalWater.value,
                      maxValue: 8,
                      unit: 'glasses',
                      icon: Icons.water_drop_rounded,
                      color: AppColors.waterBlue,
                    ),
                    const SizedBox(height: 16),
                    MetricCard(
                      title: 'Calories Consumed',
                      currentValue: controller.totalCalories.value,
                      maxValue: 2500,
                      unit: 'kcal',
                      icon: Icons.local_fire_department_rounded,
                      color: AppColors.caloriesRed,
                    ),
                  ],
                )),
          ],
        ),
      ),
    );
  }
}
