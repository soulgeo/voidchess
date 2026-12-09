import 'package:flutter/material.dart';

class MoveIndicator extends StatelessWidget {
  final bool isCapture;
  final Color color;

  const MoveIndicator({
    super.key,
    this.isCapture = false,
    this.color = const Color.fromARGB(181, 35, 35, 35), // Translucent warm slate
  });

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: CustomPaint(
        painter: _MoveIndicatorPainter(
          isCapture: isCapture,
          color: color,
        ),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _MoveIndicatorPainter extends CustomPainter {
  final bool isCapture;
  final Color color;

  const _MoveIndicatorPainter({
    required this.isCapture,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    if (isCapture) {
      final strokeWidth = size.width * 0.085;
      final paint = Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth;

      // Leaves slight breathing room inside the square edges
      final radius = (size.width / 2) - (strokeWidth / 2) - (size.width * 0.04);
      canvas.drawCircle(center, radius, paint);
    } else {
      final paint = Paint()
        ..color = color
        ..style = PaintingStyle.fill;

      // Roughly 28% of the square width
      final radius = size.width * 0.14;
      canvas.drawCircle(center, radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _MoveIndicatorPainter oldDelegate) {
    return oldDelegate.isCapture != isCapture || oldDelegate.color != color;
  }
}