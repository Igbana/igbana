import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

class LandingBackground extends StatelessWidget {
  const LandingBackground({super.key, required this.animation});

  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: AnimatedBuilder(
            animation: animation,
            builder: (context, child) =>
                CustomPaint(painter: _StarfieldPainter(animation.value)),
          ),
        ),
        const Positioned(
          top: 100,
          right: -180,
          child: _GlowOrb(color: Color(0xFF4932A8), size: 420),
        ),
        const Positioned(
          top: 950,
          left: -220,
          child: _GlowOrb(color: Color(0xFF174E72), size: 440),
        ),
      ],
    );
  }
}

class _GlowOrb extends StatelessWidget {
  const _GlowOrb({required this.color, required this.size});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [color.withValues(alpha: 0.19), Colors.transparent],
          ),
        ),
      ),
    );
  }
}

class _StarfieldPainter extends CustomPainter {
  const _StarfieldPainter(this.progress);

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final random = math.Random(42);
    final paint = Paint()..style = PaintingStyle.fill;
    for (var index = 0; index < 95; index++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      final radius = random.nextDouble() * 1.3 + 0.25;
      final twinkle = (math.sin(progress * math.pi * 2 + index) + 1) / 2;
      paint.color = Colors.white.withValues(
        alpha: 0.12 + twinkle * (index % 4 == 0 ? 0.46 : 0.2),
      );
      canvas.drawCircle(Offset(x, y), radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _StarfieldPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
