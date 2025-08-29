import 'package:flutter/material.dart';
import '../../../../core/app_theme.dart';

class BeautyIllustration extends StatelessWidget {
  const BeautyIllustration({super.key, this.size = 180});
  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(size: Size(size, size), painter: _BeautyPainter());
  }
}

class _BeautyPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final c = size.width;
    final paint = Paint()..style = PaintingStyle.fill..isAntiAlias = true;

    // Brocha (mango)
    paint.color = AppTheme.plum;
    final handle = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(c*0.35, c*0.65), width: c*0.12, height: c*0.42),
      Radius.circular(c*0.06));
    canvas.drawRRect(handle, paint);

    // Brocha (cerdas)
    paint.color = AppTheme.blush;
    final bristles = Path()
      ..moveTo(c*0.25, c*0.45)
      ..quadraticBezierTo(c*0.35, c*0.25, c*0.55, c*0.35)
      ..quadraticBezierTo(c*0.58, c*0.55, c*0.40, c*0.58)
      ..close();
    canvas.drawPath(bristles, paint);

    // Labial (tubo)
    paint.color = AppTheme.rose;
    final lipstickBody = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(c*0.68, c*0.62), width: c*0.18, height: c*0.34),
      Radius.circular(c*0.04));
    canvas.drawRRect(lipstickBody, paint);

    // Labial (bala)
    paint.color = AppTheme.plum;
    final tip = Path()
      ..moveTo(c*0.59, c*0.45)
      ..quadraticBezierTo(c*0.72, c*0.30, c*0.77, c*0.46)
      ..lineTo(c*0.77, c*0.55)
      ..lineTo(c*0.59, c*0.55)
      ..close();
    canvas.drawPath(tip, paint);

    // Sombras (pastilla)
    paint.color = AppTheme.petal;
    final pan = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(c*0.48, c*0.82), width: c*0.36, height: c*0.10),
      Radius.circular(c*0.10));
    canvas.drawRRect(pan, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
