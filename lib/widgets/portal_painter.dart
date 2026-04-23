import 'package:flutter/material.dart';
import 'dart:math';

class PortalPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final paintBase = Paint()
      ..color = Colors.greenAccent.withValues(alpha: 0.2)
      ..style = PaintingStyle.fill;
    
    canvas.drawCircle(center, size.width / 2, paintBase);

    final paintRings = Paint()
      ..color = Colors.greenAccent
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    // Desenhando círculos com "falhas" ou pontos para dar percepção de rotação
    for (int i = 0; i < 8; i++) {
      double angle = i * pi / 4; // Distribui 8 pontos ao redor do centro
      Offset dotPos = center + Offset(
        cos(angle) * (size.width * 0.35), 
        sin(angle) * (size.width * 0.35)
      );
      canvas.drawCircle(dotPos, 4, paintRings..style = PaintingStyle.fill);
    }

    // Círculos concêntricos para profundidade
    paintRings.style = PaintingStyle.stroke;
    for (int i = 1; i <= 3; i++) {
      canvas.drawCircle(center, (size.width / 2) * (i / 4), paintRings);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}