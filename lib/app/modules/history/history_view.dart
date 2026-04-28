import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'history_controller.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/stat_item.dart';

class HistoryView extends GetView<HistoryController> {
  const HistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('History')),
      body: Obx(() {
        if (controller.logs.isEmpty) {
          return const EmptyState(
            message: 'No tracking data found.',
            icon: Icons.history_rounded,
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(24.0),
          itemCount: controller.logs.length,
          separatorBuilder: (context, index) => const SizedBox(height: 16),
          itemBuilder: (context, index) {
            final log = controller.logs[index];
            final dateStr = DateFormat('MMM dd, yyyy').format(log.date);

            return Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      dateStr,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        StatItem(
                          icon: Icons.directions_walk,
                          value: '${log.steps}',
                          color: AppColors.stepsOrange,
                        ),
                        StatItem(
                          icon: Icons.water_drop,
                          value: '${log.waterGlasses}',
                          color: AppColors.waterBlue,
                        ),
                        StatItem(
                          icon: Icons.local_fire_department,
                          value: '${log.calories}',
                          color: AppColors.caloriesRed,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
