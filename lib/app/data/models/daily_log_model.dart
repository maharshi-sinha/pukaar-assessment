class DailyLogModel {
  final String id;
  final DateTime date;
  final int steps;
  final int waterGlasses;
  final int calories;

  DailyLogModel({
    required this.id,
    required this.date,
    required this.steps,
    required this.waterGlasses,
    required this.calories,
  });

  factory DailyLogModel.fromJson(Map<String, dynamic> json) {
    return DailyLogModel(
      id: json['id'] as String,
      date: DateTime.parse(json['date'] as String),
      steps: json['steps'] as int,
      waterGlasses: json['waterGlasses'] as int,
      calories: json['calories'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'steps': steps,
      'waterGlasses': waterGlasses,
      'calories': calories,
    };
  }

  DailyLogModel copyWith({
    String? id,
    DateTime? date,
    int? steps,
    int? waterGlasses,
    int? calories,
  }) {
    return DailyLogModel(
      id: id ?? this.id,
      date: date ?? this.date,
      steps: steps ?? this.steps,
      waterGlasses: waterGlasses ?? this.waterGlasses,
      calories: calories ?? this.calories,
    );
  }
}
