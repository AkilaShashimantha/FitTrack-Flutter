import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../models/user_stats.dart';
import '../models/activity.dart';
import '../widgets/logo_painter.dart';
import '../widgets/stats_card.dart';
import '../widgets/activity_chart.dart';
import '../widgets/activity_logger_modal.dart';
import '../widgets/profile_drawer.dart';

class ZeroGravHome extends StatefulWidget {
  const ZeroGravHome({super.key});

  @override
  State<ZeroGravHome> createState() => _ZeroGravHomeState();
}

class _ZeroGravHomeState extends State<ZeroGravHome> with SingleTickerProviderStateMixin {
  late UserStats _userStats;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _userStats = UserStats();
    _loadData();
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    final String? userStatsJson = prefs.getString('user_stats');
    if (userStatsJson != null) {
      setState(() {
        _userStats = UserStats.fromJson(jsonDecode(userStatsJson));
      });
    }
    setState(() {
      _isLoading = false;
    });
  }

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('user_stats', jsonEncode(_userStats.toJson()));
  }

  void _logActivity(String type, int duration, String intensity) {
    setState(() {
      _userStats.activities.add(Activity(
        type: type,
        durationMinutes: duration,
        intensity: intensity,
        timestamp: DateTime.now(),
      ));
      _userStats.activeMinutes += duration;
      
      // Calorie estimation
      int calPerMin = intensity == 'High' ? 10 : (intensity == 'Medium' ? 7 : 4);
      _userStats.caloriesBurned += duration * calPerMin;

      // Step calculation (approximate)
      int stepsPerMin = 0;
      if (type == 'Running') stepsPerMin = 160;
      else if (type == 'Walking') stepsPerMin = 100; // Assuming 'Walking' might be added or mapped
      else if (type == 'Cycling') stepsPerMin = 50; // Equivalent effort steps
      else if (type == 'Swimming') stepsPerMin = 30;
      
      // Adjust based on intensity
      if (intensity == 'High') stepsPerMin = (stepsPerMin * 1.2).round();
      if (intensity == 'Low') stepsPerMin = (stepsPerMin * 0.8).round();

      int stepsAdded = duration * stepsPerMin;
      _userStats.steps += stepsAdded;
      
      // Update today's weekly data
      if (_userStats.weeklyActivity.isNotEmpty) {
        int dayIndex = DateTime.now().weekday - 1; // 1 (Mon) -> 0, 7 (Sun) -> 6
        if (dayIndex >= 0 && dayIndex < _userStats.weeklyActivity.length) {
          _userStats.weeklyActivity[dayIndex] += duration;
        }
      }
    });
    _saveData();
    _checkGoalCompletion();
  }

  void _checkGoalCompletion() {
    if (_userStats.steps >= _userStats.dailyStepGoal) {
      // Simple in-app notification
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Goal Reached! Great job, ${_userStats.userName}!', style: const TextStyle(color: Colors.black)),
          backgroundColor: AppColors.neonCyan,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  void _updateGoal(int newGoal) {
    setState(() {
      _userStats.dailyStepGoal = newGoal;
    });
    _saveData();
  }

  void _updateName(String newName) {
    setState(() {
      _userStats.userName = newName;
    });
    _saveData();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: AppColors.deepSpaceBlack,
        body: Center(child: CircularProgressIndicator(color: AppColors.neonCyan)),
      );
    }

    return Scaffold(
      key: _scaffoldKey,
      drawer: ProfileDrawer(
        currentGoal: _userStats.dailyStepGoal,
        userName: _userStats.userName,
        onGoalChanged: _updateGoal,
        onNameChanged: _updateName,
      ),
      body: Stack(
        children: [
          // Background Elements
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.galaxyPurple.withValues(alpha: 0.1),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.galaxyPurple.withValues(alpha: 0.2),
                    blurRadius: 100,
                    spreadRadius: 50,
                  ),
                ],
              ),
            ),
          ),
          
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Custom App Bar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const SizedBox(
                            width: 40,
                            height: 40,
                            child: CustomPaint(
                              painter: LogoPainter(),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text('FIT TRACK', style: AppTextStyles.heading.copyWith(fontSize: 20)),
                        ],
                      ),
                      IconButton(
                        icon: const Icon(Icons.person_outline, color: AppColors.neonCyan),
                        onPressed: () => _scaffoldKey.currentState?.openDrawer(),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('DASHBOARD', style: AppTextStyles.subHeading),
                        const SizedBox(height: 20),
                        
                        // Dashboard Stats
                        SizedBox(
                          height: 200,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            children: [
                              StatsCard(
                                title: 'Steps',
                                value: '${_userStats.steps}',
                                subValue: '/ ${_userStats.dailyStepGoal}',
                                progress: (_userStats.steps / _userStats.dailyStepGoal).clamp(0.0, 1.0),
                                color: AppColors.neonCyan,
                                icon: Icons.directions_walk,
                              ),
                              const SizedBox(width: 16),
                              StatsCard(
                                title: 'Calories',
                                value: '${_userStats.caloriesBurned}',
                                subValue: 'kcal',
                                progress: (_userStats.caloriesBurned / 1000).clamp(0.0, 1.0),
                                color: AppColors.galaxyPurple,
                                icon: Icons.local_fire_department,
                              ),
                              const SizedBox(width: 16),
                              StatsCard(
                                title: 'Active',
                                value: '${_userStats.activeMinutes}',
                                subValue: 'mins',
                                progress: (_userStats.activeMinutes / 60).clamp(0.0, 1.0),
                                color: Colors.orangeAccent,
                                icon: Icons.timer,
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 30),
                        Text('WEEKLY ACTIVITY', style: AppTextStyles.subHeading),
                        const SizedBox(height: 20),
                        
                        // Progress Visualization
                        Container(
                          height: 200,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceColor.withValues(alpha: 0.5),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
                          ),
                          child: ActivityChart(weeklyData: _userStats.weeklyActivity),
                        ),

                        const SizedBox(height: 30),
                        Text('RECENT LOGS', style: AppTextStyles.subHeading),
                        const SizedBox(height: 10),
                        
                        // Recent Logs List
                        if (_userStats.activities.isEmpty)
                          const Padding(
                            padding: EdgeInsets.all(16.0),
                            child: Text("No activities logged yet.", style: TextStyle(color: Colors.white54)),
                          )
                        else
                          ..._userStats.activities.reversed.take(3).map((activity) => Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceColor,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: AppColors.neonCyan.withValues(alpha: 0.1),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    _getActivityIcon(activity.type),
                                    color: AppColors.neonCyan,
                                    size: 20,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(activity.type, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.bold)),
                                    Text('${activity.intensity} Intensity', style: AppTextStyles.body.copyWith(color: AppColors.textGrey, fontSize: 12)),
                                  ],
                                ),
                                const Spacer(),
                                Text('${activity.durationMinutes} min', style: AppTextStyles.body.copyWith(fontWeight: FontWeight.bold)),
                              ],
                            ),
                          )),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showActivityLogger(context),
        backgroundColor: AppColors.neonCyan,
        child: const Icon(Icons.add, color: Colors.black),
      ),
    );
  }

  IconData _getActivityIcon(String type) {
    switch (type) {
      case 'Running': return Icons.directions_run;
      case 'Cycling': return Icons.directions_bike;
      case 'Yoga': return Icons.self_improvement;
      case 'Swimming': return Icons.pool;
      case 'HIIT': return Icons.flash_on;
      default: return Icons.fitness_center;
    }
  }

  void _showActivityLogger(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => ActivityLoggerModal(onLog: _logActivity),
    );
  }
}
