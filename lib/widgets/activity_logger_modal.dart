import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class ActivityLoggerModal extends StatefulWidget {
  final Function(String, int, String) onLog;

  const ActivityLoggerModal({super.key, required this.onLog});

  @override
  State<ActivityLoggerModal> createState() => _ActivityLoggerModalState();
}

class _ActivityLoggerModalState extends State<ActivityLoggerModal> {
  String _selectedActivity = 'Running';
  String _selectedIntensity = 'Medium';
  double _duration = 30;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: AppColors.surfaceColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Log Activity', style: AppTextStyles.heading.copyWith(color: AppColors.neonCyan)),
          const SizedBox(height: 24),
          
          Text('Activity Type', style: AppTextStyles.subHeading),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            children: ['Running', 'Walking', 'Cycling', 'Yoga', 'Swimming'].map((type) {
              final isSelected = _selectedActivity == type;
              return ChoiceChip(
                label: Text(type),
                selected: isSelected,
                onSelected: (selected) => setState(() => _selectedActivity = type),
                selectedColor: AppColors.neonCyan,
                labelStyle: TextStyle(color: isSelected ? Colors.black : Colors.white),
                backgroundColor: AppColors.deepSpaceBlack,
              );
            }).toList(),
          ),
          
          const SizedBox(height: 24),
          Text('Intensity', style: AppTextStyles.subHeading),
          const SizedBox(height: 12),
          Row(
            children: ['Low', 'Medium', 'High'].map((intensity) {
              final isSelected = _selectedIntensity == intensity;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _selectedIntensity = intensity),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.galaxyPurple : AppColors.deepSpaceBlack,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: isSelected ? AppColors.galaxyPurple : Colors.white24),
                    ),
                    alignment: Alignment.center,
                    child: Text(intensity, style: const TextStyle(color: Colors.white)),
                  ),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 24),
          Text('Duration: ${_duration.round()} min', style: AppTextStyles.subHeading),
          Slider(
            value: _duration,
            min: 5,
            max: 180,
            divisions: 35,
            activeColor: AppColors.neonCyan,
            inactiveColor: Colors.white10,
            onChanged: (val) => setState(() => _duration = val),
          ),

          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                widget.onLog(_selectedActivity, _duration.round(), _selectedIntensity);
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.neonCyan,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('LOG WORKOUT', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16)),
            ),
          ),
          const SizedBox(height: 20), // Bottom padding
        ],
      ),
    );
  }
}
