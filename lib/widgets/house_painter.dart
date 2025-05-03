import 'package:flutter/material.dart';

class HousePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    // Draw house base
    final path = Path()
      ..moveTo(size.width * 0.2, size.height * 0.6)
      ..lineTo(size.width * 0.2, size.height * 0.3)
      ..lineTo(size.width * 0.5, size.height * 0.1)
      ..lineTo(size.width * 0.8, size.height * 0.3)
      ..lineTo(size.width * 0.8, size.height * 0.6)
      ..lineTo(size.width * 0.2, size.height * 0.6);

    // Draw door
    final doorPath = Path()
      ..moveTo(size.width * 0.4, size.height * 0.6)
      ..lineTo(size.width * 0.4, size.height * 0.4)
      ..lineTo(size.width * 0.5, size.height * 0.4)
      ..lineTo(size.width * 0.5, size.height * 0.6);

    // Draw window
    final windowPath = Path()
      ..addRect(Rect.fromLTWH(
        size.width * 0.6,
        size.height * 0.4,
        size.width * 0.1,
        size.height * 0.1,
      ));

    canvas.drawPath(path, paint);
    canvas.drawPath(doorPath, paint);
    canvas.drawPath(windowPath, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
