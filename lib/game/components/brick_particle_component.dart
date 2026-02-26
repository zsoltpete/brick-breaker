import 'dart:math';
import 'dart:ui';
import 'package:flame/components.dart';
import 'package:flame/particles.dart';
import '../../core/theme/app_colors.dart';

/// Pixel art brick destruction particle burst.
class BrickParticleComponent extends ParticleSystemComponent {
  BrickParticleComponent({required Vector2 origin})
      : super(
          position: origin,
          particle: _buildBurst(),
        );

  static const _colors = [
    AppColors.particleA,
    AppColors.particleB,
    AppColors.particleC,
  ];

  static Particle _buildBurst() {
    final rng = Random();
    return Particle.generate(
      count: 12,
      generator: (i) {
        final angle = (i / 12) * 2 * pi + rng.nextDouble() * 0.4;
        final speed = 60.0 + rng.nextDouble() * 80.0;
        final color = _colors[rng.nextInt(_colors.length)];
        return AcceleratedParticle(
          acceleration: Vector2(0, 200),
          speed: Vector2(cos(angle) * speed, sin(angle) * speed),
          child: ComputedParticle(
            renderer: (Canvas canvas, Particle particle) {
              final paint = Paint()
                ..color = color.withValues(alpha: 1.0 - particle.progress)
                ..filterQuality = FilterQuality.none;
              canvas.drawRect(
                Rect.fromCenter(center: Offset.zero, width: 4.0, height: 4.0),
                paint,
              );
            },
          ),
        );
      },
      lifespan: 0.6,
    );
  }
}
