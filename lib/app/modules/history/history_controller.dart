import 'package:get/get.dart';
import '../../data/models/daily_log_model.dart';
import '../../data/services/storage_service.dart';

class HistoryController extends GetxController {
  final _storageService = Get.find<StorageService>();

  final logs = <DailyLogModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadHistory();
  }

  void loadHistory() {
    final allLogs = _storageService.getLogs();
    allLogs.sort((a, b) => b.date.compareTo(a.date));
    logs.assignAll(allLogs);
  }
}
