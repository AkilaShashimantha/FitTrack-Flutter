import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'progress_painter.dart';

class StatsCard extends StatelessWidget {
  final String title;
  final String value;
  final String subValue;
  final double progress;
  final Color color;
  final IconData icon;

  const StatsCard({
    super.key,
    required this.title,
    required this.value,
    required this.subValue,
    required this.progress,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 80,
            height: 80,
            child: CustomPaint(
              painter: ProgressPainter(progress: progress, color: color),
              child: Center(
                child: Icon(icon, color: color, size: 30),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(title, style: AppTextStyles.subHeading.copyWith(fontSize: 14)),
          const SizedBox(height: 4),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(text: value, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.bold, fontSize: 18)),
                TextSpan(text: ' $subValue', style: AppTextStyles.body.copyWith(fontSize: 10, color: AppColors.textGrey)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
