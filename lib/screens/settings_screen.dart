import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../services/theme_service.dart';
import 'splash_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeService = ThemeService();

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text('Settings', style: AppTextStyles.heading),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.neonCyan),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: AnimatedBuilder(
        animation: themeService,
        builder: (context, _) {
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text('General', style: AppTextStyles.subHeading),
              const SizedBox(height: 10),
              ListTile(
                tileColor: Theme.of(context).colorScheme.surface,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                leading: const Icon(Icons.palette, color: AppColors.neonCyan),
                title: Text('Dark Mode', style: AppTextStyles.body),
                trailing: Switch(
                  value: themeService.isDarkMode,
                  onChanged: (val) {
                    themeService.toggleTheme();
                  },
                  activeColor: AppColors.neonCyan,
                ),
              ),
              const SizedBox(height: 10),
              ListTile(
                tileColor: Theme.of(context).colorScheme.surface,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                leading: const Icon(Icons.notifications, color: AppColors.neonCyan),
                title: Text('Notifications', style: AppTextStyles.body),
                trailing: FutureBuilder<bool>(
                  future: ThemeService().getNotificationPreference(),
                  builder: (context, snapshot) {
                    return Switch(
                      value: snapshot.data ?? false,
                      onChanged: (val) {
                        ThemeService().setNotificationPreference(val);
                        // Force rebuild to show new state (or use a state management solution)
                        (context as Element).markNeedsBuild();
                      },
                      activeColor: AppColors.neonCyan,
                    );
                  },
                ),
              ),
              const SizedBox(height: 30),
              const SizedBox(height: 10),
              ListTile(
                tileColor: Theme.of(context).colorScheme.surface,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                leading: const Icon(Icons.delete_outline, color: Colors.redAccent),
                title: const Text('Reset Data', style: TextStyle(color: Colors.redAccent)),
                onTap: () => _showResetConfirmation(context),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showResetConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surfaceColor,
        title: Text('Reset Data?', style: AppTextStyles.heading.copyWith(fontSize: 20)),
        content: Text(
          'This will permanently delete all your activity history and stats. This action cannot be undone.',
          style: AppTextStyles.body.copyWith(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.white54)),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context); // Close dialog
              await _resetData(context);
            },
            child: const Text('Reset', style: TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );
  }

  Future<void> _resetData(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user_stats');
    
    if (context.mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => const SplashScreen()),
        (route) => false,
      );
    }
  }
}
