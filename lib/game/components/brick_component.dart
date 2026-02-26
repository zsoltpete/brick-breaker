import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame_bloc/flame_bloc.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/services.dart';
import '../../audio/sfx_engine.dart';
import '../../core/constants/game_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../domain/entities/brick.dart';
import '../../domain/entities/power_up_type.dart';
import '../../presentation/bloc/game/game_bloc.dart';
import '../../presentation/bloc/game/game_state.dart';

class BrickComponent extends RectangleComponent
    with FlameBlocListenable<GameBloc, GameState> {
  BrickComponent({required this.brickId, required Brick brick})
      : _brick = brick,
        super(
          size: Vector2(GameConstants.brickWidth, GameConstants.brickHeight),
          paint: Paint()
            ..color = _colorForHealth(brick.health)
            ..filterQuality = FilterQuality.none,
          position: _positionFromBrick(brick),
        );

  final int brickId;
  Brick _brick;
  bool _isDestroyed = false;

  // Cached Paint objects for the power-up chip — initialised in onLoad() to
  // avoid allocating new instances on every render() call.
  late Paint _chipBgPaint;
  late Paint _chipSymbolPaint;
  late Paint _chipOutlinePaint;

  // Exposed so BallComponent can guard against ghost-hitbox collisions.
  bool get isDestroyed => _isDestroyed;


  static Vector2 _positionFromBrick(Brick brick) {
    return Vector2(
      brick.col * (GameConstants.brickWidth + GameConstants.brickPadding),
      GameConstants.brickTopOffset +
          brick.row * (GameConstants.brickHeight + GameConstants.brickPadding),
    );
  }

  static Color _colorForHealth(int health) {
    switch (health) {
      case 1:
        return AppColors.brickHealth1;
      case 2:
        return AppColors.brickHealth2;
      case >= 3:
        return AppColors.brickHealth3;
      default:
        return AppColors.brickIndestructible;
    }
  }

  static Color _chipColorForType(PowerUpType type) {
    switch (type) {
      case PowerUpType.multiBall:
        return AppColors.powerUpMultiBall;
      case PowerUpType.tripleBall:
        return AppColors.powerUpTripleBall;
      case PowerUpType.slowBall:
        return AppColors.powerUpSlowBall;
      case PowerUpType.narrowPaddle:
        return AppColors.powerUpNarrowPaddle;
      case PowerUpType.fastBall:
        return AppColors.powerUpFastBall;
      case PowerUpType.ghostBall:
        return AppColors.powerUpGhostBall;
    }
  }

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    add(RectangleHitbox());
    _chipBgPaint = Paint()
      ..color = _brick.powerUpType != null
          ? _chipColorForType(_brick.powerUpType!)
          : const Color(0x00000000)
      ..filterQuality = FilterQuality.none
      ..isAntiAlias = false;
    _chipSymbolPaint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..filterQuality = FilterQuality.none
      ..isAntiAlias = false;
    _chipOutlinePaint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..filterQuality = FilterQuality.none
      ..isAntiAlias = false
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    if (_brick.powerUpType == null) return;
    _drawPowerUpChip(canvas, _brick.powerUpType!);
  }

  void _drawPowerUpChip(Canvas canvas, PowerUpType type) {
    const double chip = GameConstants.brickPowerUpChipSize;
    final double cx = (size.x - chip) / 2;
    final double cy = (size.y - chip) / 2;

    canvas.save();
    canvas.translate(cx, cy);

    // Chip background — uses cached Paint initialised in onLoad()
    canvas.drawRRect(
      RRect.fromLTRBR(0, 0, chip, chip, const Radius.circular(2)),
      _chipBgPaint,
    );

    // White symbol — uses cached Paint initialised in onLoad()
    switch (type) {
      case PowerUpType.multiBall:
        canvas.drawCircle(const Offset(3.5, 7), 1.5, _chipSymbolPaint);
        canvas.drawCircle(const Offset(10.5, 7), 1.5, _chipSymbolPaint);
      case PowerUpType.tripleBall:
        canvas.drawCircle(const Offset(2.5, 7), 1.5, _chipSymbolPaint);
        canvas.drawCircle(const Offset(7, 7), 1.5, _chipSymbolPaint);
        canvas.drawCircle(const Offset(11.5, 7), 1.5, _chipSymbolPaint);
      case PowerUpType.slowBall:
        canvas.drawRect(const Rect.fromLTWH(6, 1, 2, 7), _chipSymbolPaint);
        final Path arrow = Path()
          ..moveTo(3, 8)
          ..lineTo(11, 8)
          ..lineTo(7, 12)
          ..close();
        canvas.drawPath(arrow, _chipSymbolPaint);
      case PowerUpType.narrowPaddle:
        canvas.drawRect(const Rect.fromLTWH(3, 6, 8, 2), _chipSymbolPaint);
      case PowerUpType.fastBall:
        // Upward arrow – indicates increased speed
        canvas.drawRect(const Rect.fromLTWH(6, 3, 2, 7), _chipSymbolPaint);
        final Path upArrow = Path()
          ..moveTo(3, 5)
          ..lineTo(11, 5)
          ..lineTo(7, 1)
          ..close();
        canvas.drawPath(upArrow, _chipSymbolPaint);
      case PowerUpType.ghostBall:
        // Hollow circle – represents a transparent/ghost ball.
        // Uses _chipOutlinePaint cached in onLoad() to avoid per-frame alloc.
        canvas.drawCircle(const Offset(7, 7), 4, _chipOutlinePaint);
    }

    canvas.restore();
  }

  @override
  void onNewState(GameState state) {
    // Guard: already processed destruction; waiting for Flame to remove us.
    if (_isDestroyed) return;

    final updated = state.bricks.where((b) => b.id == brickId).firstOrNull;
    if (updated == null) return;

    if (updated.isDestroyed) {
      _isDestroyed = true;
      HapticFeedback.lightImpact();
      SfxEngine.instance.playBrickHit();
      removeFromParent();
      return;
    }

    if (updated.health != _brick.health) {
      _brick = updated;
      paint.color = _colorForHealth(updated.health);
    }
  }
}
