import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class WaveBackground extends StatelessWidget {
  final Widget child;
  final bool showHospitalBuilding;
  final double bottomPadding;

  const WaveBackground({
    super.key,
    required this.child,
    this.showHospitalBuilding = true,
    this.bottomPadding = 50.0,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background wave decoration
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          height: 120,
          child: IgnorePointer(
            child: Stack(
              children: [
                if (showHospitalBuilding)
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 30,
                    child: Opacity(
                      opacity: 0.12,
                      child: Icon(
                        Icons.local_hospital_rounded,
                        size: 90,
                        color: AppTheme.blueColor,
                      ),
                    ),
                  ),
                CustomPaint(
                  size: const Size(double.infinity, 120),
                  painter: _WavePainter(),
                ),
              ],
            ),
          ),
        ),

        // Foreground content with bottom padding so buttons sit above wave curve
        Positioned.fill(
          child: Padding(
            padding: EdgeInsets.only(bottom: bottomPadding),
            child: child,
          ),
        ),
      ],
    );
  }
}

class _WavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Red Wave (Top layer)
    final redPaint = Paint()
      ..color = AppTheme.redColor
      ..style = PaintingStyle.fill;

    final redPath = Path()
      ..moveTo(0, size.height * 0.7)
      ..quadraticBezierTo(
        size.width * 0.35,
        size.height * 0.45,
        size.width * 0.7,
        size.height * 0.65,
      )
      ..quadraticBezierTo(
        size.width * 0.85,
        size.height * 0.75,
        size.width,
        size.height * 0.55,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(redPath, redPaint);

    // Blue Wave (Bottom overlay)
    final bluePaint = Paint()
      ..color = AppTheme.blueColor
      ..style = PaintingStyle.fill;

    final bluePath = Path()
      ..moveTo(0, size.height * 0.8)
      ..quadraticBezierTo(
        size.width * 0.4,
        size.height * 0.5,
        size.width * 0.75,
        size.height * 0.75,
      )
      ..quadraticBezierTo(
        size.width * 0.9,
        size.height * 0.85,
        size.width,
        size.height * 0.7,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(bluePath, bluePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
