import 'package:flutter/material.dart';

/// WhatsApp-style mark: green disc, white chat bubble with a tail, handset.
/// Painted locally (the bundled Material icons have no WhatsApp glyph).
class WhatsAppBrandIcon extends StatelessWidget {
  const WhatsAppBrandIcon({super.key, this.size = 32});

  final double size;

  static const Color brandGreen = Color(0xFF25D366);

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size.square(size),
            painter: const _WhatsAppBubblePainter(),
          ),
          Icon(Icons.call, color: Colors.white, size: size * 0.36),
        ],
      ),
    );
  }
}

class _WhatsAppBubblePainter extends CustomPainter {
  const _WhatsAppBubblePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.shortestSide;
    final center = Offset(size.width / 2, size.height / 2);
    canvas.drawCircle(
      center,
      s / 2,
      Paint()..color = WhatsAppBrandIcon.brandGreen,
    );

    final stroke = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.07
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    final r = s * 0.29;
    // Bubble ring, open at the lower-left where the tail joins.
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: r),
      2.62, // 150°
      5.41, // ends at 100°: gap 100°–150°
      false,
      stroke,
    );
    final tail = Path()
      ..moveTo(center.dx + r * -0.17, center.dy + r * 0.98)
      ..lineTo(center.dx - r * 1.1, center.dy + r * 1.1)
      ..lineTo(center.dx + r * -0.87, center.dy + r * 0.5);
    canvas.drawPath(tail, stroke);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
