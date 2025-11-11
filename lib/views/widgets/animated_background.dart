// Animated Particles Background (Dark Flutter Theme)
import 'dart:math' as math;
import 'package:flutter/material.dart';

class ParticlesBackground extends StatefulWidget {
  final Widget child;
  const ParticlesBackground({Key? key, required this.child}) : super(key: key);

  @override
  State<ParticlesBackground> createState() => _ParticlesBackgroundState();
}

class _ParticlesBackgroundState extends State<ParticlesBackground> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 25),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF0A0E27), // Deep navy background
            Color(0xFF141A35), // Slightly lighter tone
          ],
        ),
      ),
      child: Stack(
        children: [
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return CustomPaint(
                painter: ParticlesPainter(_controller.value),
                child: Container(),
              );
            },
          ),
          widget.child,
        ],
      ),
    );
  }
}

class ParticlesPainter extends CustomPainter {
  final double animation;
  ParticlesPainter(this.animation);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    for (int i = 0; i < 60; i++) {
      final progress = (animation + i / 60) % 1;
      final x = (size.width * progress + (i * 37) % size.width) % size.width;
      final y = (size.height * ((i * 0.25 + progress * 0.5) % 1));

      final opacity = (math.sin(animation * math.pi * 2 + i) + 1) / 2;

      paint.color = [
        const Color(0xFF02569B), // Flutter Blue
        const Color(0xFF00B4AB), // Dart Teal
        const Color(0xFF64FFDA), // Light Cyan
      ][i % 3].withOpacity(opacity * 0.25);

      canvas.drawCircle(Offset(x, y), 2.5 + (i % 3) * 1.2, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
