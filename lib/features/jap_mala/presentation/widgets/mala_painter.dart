import 'package:flutter/material.dart';
import 'dart:math';

class MalaPainter extends CustomPainter {
  final int totalBeads;
  final int currentBead;
  final double animationValue;

  MalaPainter({
    required this.totalBeads,
    required this.currentBead,
    required this.animationValue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width, size.height) / 2 - 40;

    // Draw circle background
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );

    // Draw beads
    for (int i = 0; i < totalBeads; i++) {
      final angle = (i / totalBeads) * 2 * pi - pi / 2;
      final x = center.dx + radius * cos(angle);
      final y = center.dy + radius * sin(angle);

      final beadColor = _getBeadColor(i);
      canvas.drawCircle(
        Offset(x, y),
        8,
        Paint()
          ..color = beadColor
          ..style = PaintingStyle.fill,
      );

      // Add glow to active bead
      if (i == currentBead) {
        canvas.drawCircle(
          Offset(x, y),
          8 + (animationValue * 4),
          Paint()
            ..color = Colors.amber.withValues(alpha: 0.3 - animationValue * 0.3)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2,
        );
      }
    }

    // Draw center meru (mountain bead)
    canvas.drawCircle(
      center,
      12,
      Paint()
        ..color = const Color(0xFFFFD700)
        ..style = PaintingStyle.fill,
    );

    // Draw counter numbers
    _drawCounterText(canvas, center, size);
  }

  Color _getBeadColor(int index) {
    if (index < currentBead) {
      return const Color(0xFF8B5D96); // Counted beads - purple
    } else if (index == currentBead) {
      return const Color(0xFFFFD700); // Current bead - gold
    } else {
      return const Color(0xFFE8B4D0); // Uncounted beads - rose
    }
  }

  void _drawCounterText(Canvas canvas, Offset center, Size size) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: '$currentBead / $totalBeads',
        style: const TextStyle(
          color: Color(0xFF2C2C2C),
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    );

    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(
        center.dx - textPainter.width / 2,
        center.dy - textPainter.height / 2 + 40,
      ),
    );
  }

  @override
  bool shouldRepaint(MalaPainter oldDelegate) {
    return oldDelegate.currentBead != currentBead ||
        oldDelegate.animationValue != animationValue;
  }
}
