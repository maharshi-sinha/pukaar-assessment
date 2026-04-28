import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../models/daily_log_model.dart';

class StorageService extends GetxService {
  final _box = GetStorage();

  static const String _isLoggedInKey = 'is_logged_in';
  static const String _logsKey = 'daily_logs';

  Future<StorageService> init() async {
    await GetStorage.init();
    return this;
  }

  bool get isLoggedIn => _box.read(_isLoggedInKey) ?? false;

  void setLoggedIn(bool value) {
    _box.write(_isLoggedInKey, value);
  }

  void logout() {
    _box.remove(_isLoggedInKey);
  }

  List<DailyLogModel> getLogs() {
    final List<dynamic>? rawLogs = _box.read(_logsKey);
    if (rawLogs == null) return [];

    return rawLogs.map((e) => DailyLogModel.fromJson(e)).toList();
  }

  void saveLog(DailyLogModel log) {
    final logs = getLogs();
    logs.add(log);

    _box.write(_logsKey, logs.map((e) => e.toJson()).toList());
  }
}
