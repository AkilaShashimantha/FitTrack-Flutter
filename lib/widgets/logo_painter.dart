import 'dart:math';
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class LogoPainter extends CustomPainter {
  const LogoPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width, size.height) / 2;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..shader = const SweepGradient(
        colors: [AppColors.neonCyan, AppColors.galaxyPurple, AppColors.neonCyan],
      ).createShader(Rect.fromCircle(center: center, radius: radius));

    // Abstract floating circle
    final path = Path();
    path.addOval(Rect.fromCircle(center: center, radius: radius * 0.8));
    
    // Add some "weightless" floating elements
    final smallCirclePaint = Paint()
      ..style = PaintingStyle.fill
      ..color = AppColors.neonCyan;
      
    canvas.drawCircle(center + Offset(radius * 0.8, 0), 4, smallCirclePaint);
    canvas.drawPath(path, paint);
    
    // Inner arc
    final arcPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..color = AppColors.galaxyPurple.withValues(alpha: 0.7);
      
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius * 0.5),
      0,
      3.14,
      false,
      arcPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
