import 'activity.dart';

class UserStats {
  int steps;
  int caloriesBurned;
  int activeMinutes;
  int dailyStepGoal;
  List<Activity> activities;
  List<int> weeklyActivity; // Mock data for last 7 days

  String userName;
  bool notificationsEnabled;

  UserStats({
    this.steps = 0,
    this.caloriesBurned = 0,
    this.activeMinutes = 0,
    this.dailyStepGoal = 10000,
    this.userName = 'Space Cadet',
    this.notificationsEnabled = false,
    List<Activity>? activities,
    List<int>? weeklyActivity,
  })  : activities = activities ?? [],
        weeklyActivity = weeklyActivity ?? [0, 0, 0, 0, 0, 0, 0];

  Map<String, dynamic> toJson() {
    return {
      'steps': steps,
      'caloriesBurned': caloriesBurned,
      'activeMinutes': activeMinutes,
      'dailyStepGoal': dailyStepGoal,
      'userName': userName,
      'notificationsEnabled': notificationsEnabled,
      'activities': activities.map((e) => e.toJson()).toList(),
      'weeklyActivity': weeklyActivity,
    };
  }

  factory UserStats.fromJson(Map<String, dynamic> json) {
    return UserStats(
      steps: json['steps'] ?? 0,
      caloriesBurned: json['caloriesBurned'] ?? 0,
      activeMinutes: json['activeMinutes'] ?? 0,
      dailyStepGoal: json['dailyStepGoal'] ?? 10000,
      userName: json['userName'] ?? 'Space Cadet',
      notificationsEnabled: json['notificationsEnabled'] ?? false,
      activities: (json['activities'] as List<dynamic>?)
              ?.map((e) => Activity.fromJson(e))
              .toList() ??
          [],
      weeklyActivity: (json['weeklyActivity'] as List<dynamic>?)
              ?.map((e) => e as int)
              .toList() ??
          [0, 0, 0, 0, 0, 0, 0],
    );
  }
}
