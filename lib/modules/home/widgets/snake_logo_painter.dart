
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class SnakeLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double scale = size.width / 100;

    canvas.save();
    canvas.scale(scale);

    // Snake body
    final bodyPaint = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 13
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final bodyPath = Path()
      ..moveTo(23, 72)
      ..cubicTo(5, 48, 25, 20, 48, 35)
      ..cubicTo(72, 52, 83, 70, 61, 77)
      ..cubicTo(43, 83, 31, 65, 43, 53)
      ..cubicTo(49, 47, 57, 43, 66, 38);

    canvas.drawPath(bodyPath, bodyPaint);

    // Snake head
    final headPaint = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.fill;

    canvas.drawCircle(
      const Offset(70, 34),
      13,
      headPaint,
    );

    // Eye
    final eyePaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.fill;

    canvas.drawCircle(
      const Offset(74, 29),
      2.8,
      eyePaint,
    );

    // Tongue
    final tonguePaint = Paint()
      ..color = AppColors.food
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      const Offset(80, 39),
      const Offset(88, 42),
      tonguePaint,
    );

    canvas.drawLine(
      const Offset(88, 42),
      const Offset(92, 38),
      tonguePaint,
    );

    canvas.drawLine(
      const Offset(88, 42),
      const Offset(92, 46),
      tonguePaint,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant SnakeLogoPainter oldDelegate) {
    return false;
  }
}
