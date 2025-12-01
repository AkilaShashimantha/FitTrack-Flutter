class Activity {
  final String type;
  final int durationMinutes;
  final String intensity; // Low, Medium, High
  final DateTime timestamp;

  Activity({
    required this.type,
    required this.durationMinutes,
    required this.intensity,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'durationMinutes': durationMinutes,
      'intensity': intensity,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory Activity.fromJson(Map<String, dynamic> json) {
    return Activity(
      type: json['type'],
      durationMinutes: json['durationMinutes'],
      intensity: json['intensity'],
      timestamp: DateTime.parse(json['timestamp']),
    );
  }
}
