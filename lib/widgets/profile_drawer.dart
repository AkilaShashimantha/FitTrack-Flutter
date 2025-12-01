import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../screens/settings_screen.dart';
import '../screens/splash_screen.dart';

class ProfileDrawer extends StatelessWidget {
  final int currentGoal;
  final String userName;
  final Function(int) onGoalChanged;
  final Function(String) onNameChanged;

  const ProfileDrawer({
    super.key,
    required this.currentGoal,
    required this.userName,
    required this.onGoalChanged,
    required this.onNameChanged,
  });

  void _showEditNameDialog(BuildContext context) {
    final TextEditingController controller = TextEditingController(text: userName);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surfaceColor,
        title: Text('Edit Name', style: AppTextStyles.heading.copyWith(fontSize: 20)),
        content: TextField(
          controller: controller,
          style: AppTextStyles.body,
          decoration: const InputDecoration(
            hintText: "Enter your name",
            hintStyle: TextStyle(color: Colors.white54),
            enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.neonCyan)),
            focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.galaxyPurple)),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.white54)),
          ),
          TextButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                onNameChanged(controller.text);
              }
              Navigator.pop(context);
            },
            child: const Text('Save', style: TextStyle(color: AppColors.neonCyan)),
          ),
        ],
      ),
    );
  }

  void _logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear(); // Clear all data
    if (context.mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => const SplashScreen()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.surfaceColor,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.deepSpaceBlack, AppColors.galaxyPurple],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const CircleAvatar(
                  radius: 25,
                  backgroundColor: AppColors.neonCyan,
                  child: Icon(Icons.person, size: 30, color: Colors.black),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: Text(userName, style: AppTextStyles.heading.copyWith(fontSize: 20), overflow: TextOverflow.ellipsis),
                    ),
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.white70, size: 18),
                      onPressed: () => _showEditNameDialog(context),
                    ),
                  ],
                ),
                const Text('Ready for lift off', style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          ListTile(
            title: Text('Daily Step Goal', style: AppTextStyles.subHeading),
            subtitle: Text('$currentGoal steps', style: const TextStyle(color: AppColors.neonCyan)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Slider(
              value: currentGoal.toDouble(),
              min: 1000,
              max: 20000,
              divisions: 19,
              activeColor: AppColors.neonCyan,
              onChanged: (val) => onGoalChanged(val.round()),
            ),
          ),
          const Divider(color: Colors.white10),
          ListTile(
            leading: const Icon(Icons.settings, color: Colors.white),
            title: const Text('Settings', style: TextStyle(color: Colors.white)),
            onTap: () {
              Navigator.pop(context); // Close drawer
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsScreen()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.redAccent),
            title: const Text('Logout', style: TextStyle(color: Colors.redAccent)),
            onTap: () => _logout(context),
          ),
        ],
      ),
    );
  }
}
