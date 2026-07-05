import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class MockMap extends StatelessWidget {
  const MockMap({required this.label, super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      decoration: BoxDecoration(
        color: const Color(0xFFE4E8EF),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: _MapPainter())),
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(999),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 16,
                    color: Colors.black.withValues(alpha: 0.12),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.location_on, color: AppTheme.softGold),
                  const SizedBox(width: 6),
                  Text(
                    label,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final roadPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.72)
      ..strokeWidth = 9
      ..strokeCap = StrokeCap.round;
    final minorPaint = Paint()
      ..color = AppTheme.softGold.withValues(alpha: 0.28)
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      Offset(0, size.height * .25),
      Offset(size.width, size.height * .72),
      roadPaint,
    );
    canvas.drawLine(
      Offset(size.width * .15, 0),
      Offset(size.width * .6, size.height),
      minorPaint,
    );
    canvas.drawLine(
      Offset(size.width * .84, 0),
      Offset(size.width * .3, size.height),
      roadPaint,
    );
    canvas.drawLine(
      Offset(0, size.height * .82),
      Offset(size.width * .72, size.height * .18),
      minorPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
