import 'dart:math' as math;
import 'package:flutter/material.dart';

class Particle {
  double x, y, vx, vy, size, life, angle, rotationSpeed;
  Color color;

  Particle({
    required this.x,
    required this.y,
    required this.vx,
    required this.vy,
    required this.size,
    required this.color,
    required this.life,
    required this.angle,
    required this.rotationSpeed,
  });
}

class ParticlesBackground extends StatefulWidget {
  final Widget child;
  const ParticlesBackground({super.key, required this.child});

  @override
  State<ParticlesBackground> createState() => _ParticlesBackgroundState();
}

class _ParticlesBackgroundState extends State<ParticlesBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<Particle> _particles = [];
  final ValueNotifier<Offset?> _mousePosition = ValueNotifier(null);
  final _random = math.Random();
  bool _disposed = false;

  final double _attractionRadius = 180.0;
  final double _connectionDistance = 140.0;
  final double _speedFactor = 1.0; // 🎛️ Change this to adjust motion intensity

  @override
  void initState() {
    super.initState();
    _controller =
    AnimationController(vsync: this, duration: const Duration(seconds: 30))
      ..repeat();

    _initParticles();
  }

  void _initParticles() {
    const colors = [
      Color(0xFF02569B),
      Color(0xFF00B4AB),
      Color(0xFF64FFDA),
      Color(0xFF4DB6AC),
      Color(0xFFFFCA28),
      Color(0xFF8E24AA),
    ];

    for (int i = 0; i < 70; i++) {
      _particles.add(Particle(
        x: _random.nextDouble() * 1200,
        y: _random.nextDouble() * 800,
        vx: (_random.nextDouble() - 0.5) * 0.4,
        vy: (_random.nextDouble() - 0.5) * 0.4,
        size: 2 + _random.nextDouble() * 3.5,
        color: colors[_random.nextInt(colors.length)],
        life: 1.0,
        angle: _random.nextDouble() * math.pi * 2,
        rotationSpeed: (_random.nextDouble() - 0.5) * 0.02,
      ));
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _controller.stop();
    _controller.dispose();
    _mousePosition.dispose();
    super.dispose();
  }

  void _updateParticles(Size size) {
    for (var p in _particles) {
      p.x += p.vx * _speedFactor;
      p.y += p.vy * _speedFactor;
      p.angle += p.rotationSpeed * _speedFactor;

      final mouse = _mousePosition.value;
      if (mouse != null) {
        final dx = mouse.dx - p.x;
        final dy = mouse.dy - p.y;
        final dist = math.sqrt(dx * dx + dy * dy);

        if (dist < _attractionRadius && dist > 0) {
          final force = (1 - dist / _attractionRadius) * 5; //speed
          p.vx += (dx / dist) * force * 0.3; //velocity
          p.vy += (dy / dist) * force * 0.1;
        }
      }

      p.vx += (_random.nextDouble() - 0.5) * 0.015;
      p.vy += (_random.nextDouble() - 0.5) * 0.015;

      p.vx *= 0.985;
      p.vy *= 0.985;

      if (p.x < -20) p.x = size.width + 20;
      if (p.x > size.width + 20) p.x = -20;
      if (p.y < -20) p.y = size.height + 20;
      if (p.y > size.height + 20) p.y = -20;

      p.life =
          0.4 + (math.sin(_controller.value * math.pi * 2 + p.angle) + 1) / 2 * 0.6;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // 🌈 Aurora gradient background
        AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            return CustomPaint(
              painter: _AuroraPainter(_controller.value),
              size: MediaQuery.of(context).size,
            );
          },
        ),

        // 🌌 Interactive particles layer
        MouseRegion(
          onHover: (e) => _mousePosition.value = e.position,
          onExit: (_) => _mousePosition.value = null,
          child: GestureDetector(
            onPanUpdate: (d) => _mousePosition.value = d.localPosition,
            onPanEnd: (_) => _mousePosition.value = null,
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                return LayoutBuilder(
                  builder: (context, constraints) {
                    if (constraints.maxWidth <= 0 || constraints.maxHeight <= 0) {
                      return widget.child;
                    }
                    return CustomPaint(
                      size: Size(constraints.maxWidth, constraints.maxHeight),
                      painter: _ParticlesPainter(
                        particles: _particles,
                        update: _updateParticles,
                        mousePosition: _mousePosition.value,
                        connectionDistance: _connectionDistance,
                        attractionRadius: _attractionRadius,
                      ),
                      child: widget.child,
                    );
                  },
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

/// 🌈 Animated Aurora Painter — soft light waves for depth
class _AuroraPainter extends CustomPainter {
  final double progress;
  _AuroraPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    final waveCount = 3;
    for (int i = 0; i < waveCount; i++) {
      final offset = progress * 2 * math.pi + i * math.pi / waveCount;
      final path = Path();

      for (double x = 0; x <= size.width; x += 10) {
        final y = size.height / 2 +
            math.sin((x / size.width * 2 * math.pi) + offset) * 60 *
                (0.4 + 0.2 * i);
        if (x == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }

      path.lineTo(size.width, size.height);
      path.lineTo(0, size.height);
      path.close();

      final colors = [
        [const Color(0xFF00B4AB), const Color(0xFF02569B)],
        [const Color(0xFF64FFDA), const Color(0xFF8E24AA)],
        [const Color(0xFFFFCA28), const Color(0xFF00B4AB)],
      ];

      paint.shader = LinearGradient(
        colors: colors[i % colors.length],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

      paint.maskFilter = const MaskFilter.blur(BlurStyle.normal, 90);
      paint.color = Colors.white.withOpacity(0.03 + i * 0.02);

      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _AuroraPainter oldDelegate) => true;
}

/// ✨ Particles Painter with Trails + Connections
class _ParticlesPainter extends CustomPainter {
  final List<Particle> particles;
  final void Function(Size) update;
  final Offset? mousePosition;
  final double connectionDistance, attractionRadius;

  _ParticlesPainter({
    required this.particles,
    required this.update,
    required this.mousePosition,
    required this.connectionDistance,
    required this.attractionRadius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    update(size);

    final linePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    // Connection lines
    for (int i = 0; i < particles.length; i++) {
      for (int j = i + 1; j < particles.length; j++) {
        final p1 = particles[i];
        final p2 = particles[j];
        final dx = p1.x - p2.x, dy = p1.y - p2.y;
        final dist = math.sqrt(dx * dx + dy * dy);
        if (dist < connectionDistance) {
          final opacity = (1 - dist / connectionDistance) * 0.25 * p1.life * p2.life;
          linePaint.color =
              Color.lerp(p1.color, p2.color, 0.5)!.withOpacity(opacity);
          canvas.drawLine(Offset(p1.x, p1.y), Offset(p2.x, p2.y), linePaint);
        }
      }
    }

    // Attraction circle
    if (mousePosition != null) {
      final attractPaint = Paint()
        ..color = const Color(0xFF64FFDA).withOpacity(0.08)
        ..style = PaintingStyle.fill;
      canvas.drawCircle(mousePosition!, attractionRadius, attractPaint);
    }

    // Particles with trails
    final paint = Paint();
    for (final p in particles) {
      final opacity = p.life;
      final speed = math.sqrt(p.vx * p.vx + p.vy * p.vy);

      // Motion trail
      if (speed > 0.2) {
        final trailPaint = Paint()
          ..color = p.color.withOpacity(opacity * 0.2)
          ..style = PaintingStyle.stroke
          ..strokeWidth = p.size * 0.6
          ..strokeCap = StrokeCap.round;
        final trailLength = speed * 15;
        canvas.drawLine(
          Offset(p.x, p.y),
          Offset(p.x - p.vx * trailLength, p.y - p.vy * trailLength),
          trailPaint,
        );
      }

      // Glowing particle core
      final glow = Paint()
        ..color = p.color.withOpacity(opacity * 0.3)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
      canvas.drawCircle(Offset(p.x, p.y), p.size * 3, glow);

      final core = Paint()
        ..shader = RadialGradient(
          colors: [
            Colors.white.withOpacity(opacity * 0.9),
            p.color.withOpacity(opacity * 0.6),
          ],
        ).createShader(Rect.fromCircle(center: Offset(p.x, p.y), radius: p.size));
      canvas.drawCircle(Offset(p.x, p.y), p.size, core);
    }

  }



  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
