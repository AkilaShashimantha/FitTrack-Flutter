import 'dart:math';
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class ActivityChart extends StatelessWidget {
  final List<int> weeklyData;

  const ActivityChart({super.key, required this.weeklyData});

  @override
  Widget build(BuildContext context) {
    final maxVal = weeklyData.reduce(max);
    
    return Column(
      children: [
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: weeklyData.asMap().entries.map((entry) {
              final heightFactor = entry.value / (maxVal == 0 ? 1 : maxVal);
              return Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    width: 12,
                    height: 100 * heightFactor,
                    decoration: BoxDecoration(
                      color: AppColors.neonCyan.withValues(alpha: 0.8),
                      borderRadius: BorderRadius.circular(6),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.neonCyan.withValues(alpha: 0.4),
                          blurRadius: 8,
                          offset: const Offset(0, -2),
                        )
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    ['M', 'T', 'W', 'T', 'F', 'S', 'S'][entry.key],
                    style: AppTextStyles.body.copyWith(color: AppColors.textGrey, fontSize: 10),
                  ),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
