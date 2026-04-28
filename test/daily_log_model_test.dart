import 'package:flutter_test/flutter_test.dart';
import 'package:pukaar_assessment/app/data/models/daily_log_model.dart';

void main() {
  group('DailyLogModel Tests', () {
    test('toJson and fromJson work correctly', () {
      final date = DateTime.now();
      final log = DailyLogModel(
        id: '123',
        date: date,
        steps: 5000,
        waterGlasses: 8,
        calories: 1500,
      );

      final json = log.toJson();
      expect(json['id'], '123');
      expect(json['steps'], 5000);
      expect(json['waterGlasses'], 8);
      expect(json['calories'], 1500);

      final deserialized = DailyLogModel.fromJson(json);
      expect(deserialized.id, '123');
      expect(deserialized.steps, 5000);
      expect(deserialized.waterGlasses, 8);
      expect(deserialized.calories, 1500);
    });
  });
}
