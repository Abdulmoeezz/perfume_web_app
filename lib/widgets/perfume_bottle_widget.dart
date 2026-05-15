import 'package:flutter/material.dart';
import '../models/perfume.dart';
import '../theme/app_theme.dart';

class PerfumeBottlePainter extends CustomPainter {
  final PerfumeCategory category;
  final Color bottleColor;

  PerfumeBottlePainter({required this.category, required this.bottleColor});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final highlightPaint = Paint()
      ..style = PaintingStyle.fill
      ..color = Colors.white.withOpacity(0.15);

    final w = size.width;
    final h = size.height;

    switch (category) {
      case PerfumeCategory.men:
        _drawMenBottle(canvas, paint, highlightPaint, w, h);
        break;
      case PerfumeCategory.women:
        _drawWomenBottle(canvas, paint, highlightPaint, w, h);
        break;
      default:
        _drawUnisexBottle(canvas, paint, highlightPaint, w, h);
    }
  }

  void _drawMenBottle(Canvas canvas, Paint paint, Paint highlight, double w, double h) {
    // Cap
    paint.color = bottleColor.withOpacity(0.7);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.35, h * 0.05, w * 0.3, h * 0.08),
        const Radius.circular(3),
      ),
      paint,
    );

    // Neck
    paint.color = bottleColor;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.4, h * 0.13, w * 0.2, h * 0.1),
        const Radius.circular(2),
      ),
      paint,
    );

    // Body
    paint.color = bottleColor.withOpacity(0.88);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.15, h * 0.23, w * 0.7, h * 0.68),
        const Radius.circular(6),
      ),
      paint,
    );

    // Label area highlight
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.22, h * 0.52, w * 0.56, h * 0.2),
        const Radius.circular(2),
      ),
      highlight,
    );

    // Shine streak
    final shinePaint = Paint()
      ..color = Colors.white.withOpacity(0.18)
      ..style = PaintingStyle.fill;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.22, h * 0.28, w * 0.08, h * 0.5),
        const Radius.circular(4),
      ),
      shinePaint,
    );
  }

  void _drawWomenBottle(Canvas canvas, Paint paint, Paint highlight, double w, double h) {
    // Decorative cap oval
    paint.color = bottleColor.withOpacity(0.7);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.18),
        width: w * 0.22,
        height: h * 0.24,
      ),
      paint,
    );

    // Neck
    paint.color = bottleColor;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.42, h * 0.28, w * 0.16, h * 0.08),
        const Radius.circular(2),
      ),
      paint,
    );

    // Body - curved oval
    paint.color = bottleColor.withOpacity(0.88);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.67),
        width: w * 0.68,
        height: h * 0.62,
      ),
      paint,
    );

    // Inner highlight oval
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.65),
        width: w * 0.44,
        height: h * 0.44,
      ),
      highlight,
    );

    // Shine
    final shinePaint = Paint()
      ..color = Colors.white.withOpacity(0.2)
      ..style = PaintingStyle.fill;
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.35, h * 0.55),
        width: w * 0.1,
        height: h * 0.22,
      ),
      shinePaint,
    );
  }

  void _drawUnisexBottle(Canvas canvas, Paint paint, Paint highlight, double w, double h) {
    // Cap
    paint.color = bottleColor.withOpacity(0.7);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.38, h * 0.06, w * 0.24, h * 0.1),
        const Radius.circular(4),
      ),
      paint,
    );

    // Body - tall rectangle with slight curve
    paint.color = bottleColor.withOpacity(0.88);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.2, h * 0.16, w * 0.6, h * 0.75),
        const Radius.circular(8),
      ),
      paint,
    );

    // Label lines
    final linePaint = Paint()
      ..color = Colors.white.withOpacity(0.2)
      ..style = PaintingStyle.fill;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.28, h * 0.32, w * 0.44, h * 0.025),
        const Radius.circular(2),
      ),
      linePaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.28, h * 0.36, w * 0.32, h * 0.025),
        const Radius.circular(2),
      ),
      linePaint,
    );

    // Center circle emblem
    canvas.drawCircle(
      Offset(w * 0.5, h * 0.62),
      w * 0.14,
      highlight,
    );

    // Shine
    final shinePaint = Paint()
      ..color = Colors.white.withOpacity(0.16)
      ..style = PaintingStyle.fill;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.24, h * 0.2, w * 0.08, h * 0.58),
        const Radius.circular(4),
      ),
      shinePaint,
    );
  }

  @override
  bool shouldRepaint(PerfumeBottlePainter oldDelegate) =>
      oldDelegate.category != category || oldDelegate.bottleColor != bottleColor;
}

class PerfumeBottleWidget extends StatelessWidget {
  final PerfumeCategory category;
  final double width;
  final double height;

  static Color _bottleColor(PerfumeCategory cat, int id) {
    final colors = {
      PerfumeCategory.men: [
        AppColors.menBottle,
        const Color(0xFF5C4A32),
        AppColors.gold,
        const Color(0xFF3D3022),
        const Color(0xFF7A6050),
      ],
      PerfumeCategory.women: [
        AppColors.womenBottle,
        const Color(0xFFB56B7A),
        const Color(0xFFD4A0A0),
        const Color(0xFF8A5060),
        const Color(0xFFC07080),
      ],
      PerfumeCategory.unisex: [
        AppColors.unisexBottle,
        const Color(0xFF5A7A6A),
        const Color(0xFF9AB0A0),
        const Color(0xFF6A8870),
        const Color(0xFF8AA090),
      ],
    };
    final list = colors[cat] ?? colors[PerfumeCategory.unisex]!;
    return list[id % list.length];
  }

  final int productId;

  const PerfumeBottleWidget({
    super.key,
    required this.category,
    required this.productId,
    this.width = 80,
    this.height = 130,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, height),
      painter: PerfumeBottlePainter(
        category: category,
        bottleColor: _bottleColor(category, productId),
      ),
    );
  }
}
