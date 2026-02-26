import 'dart:math';
import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame_bloc/flame_bloc.dart';
import 'package:flutter/painting.dart';
import '../../core/constants/game_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../domain/entities/power_up.dart';
import '../../domain/entities/power_up_type.dart';
import '../../presentation/bloc/game/game_bloc.dart';
import '../../presentation/bloc/game/game_event.dart';
import '../../presentation/bloc/game/game_state.dart';
import 'paddle_component.dart';
import 'power_up_symbols.dart';

class PowerUpComponent extends PositionComponent
    with CollisionCallbacks, FlameBlocReader<GameBloc, GameState> {
  PowerUpComponent({required PowerUp powerUp})
      : _powerUp = powerUp,
        super(
          size: Vector2.all(GameConstants.tileSize),
          position: Vector2(powerUp.x, powerUp.y),
        );

  final PowerUp _powerUp;

  double _bobTimer = 0;
  double _fallY = 0;
  bool _collected = false;
  double _flashTimer = 0;

  int get powerUpId => _powerUp.id;

  static const Radius _corner = Radius.circular(3);

  // Static cached Paint objects — allocated once, shared across all instances.
  // Using static avoids per-frame allocation and GC pressure.
  static final Paint _bgMultiBall = Paint()
    ..color = AppColors.powerUpMultiBall
    ..filterQuality = FilterQuality.none
    ..isAntiAlias = false;

  static final Paint _bgTripleBall = Paint()
    ..color = AppColors.powerUpTripleBall
    ..filterQuality = FilterQuality.none
    ..isAntiAlias = false;

  static final Paint _bgSlowBall = Paint()
    ..color = AppColors.powerUpSlowBall
    ..filterQuality = FilterQuality.none
    ..isAntiAlias = false;

  static final Paint _bgNarrowPaddle = Paint()
    ..color = AppColors.powerUpNarrowPaddle
    ..filterQuality = FilterQuality.none
    ..isAntiAlias = false;

  static final Paint _bgFastBall = Paint()
    ..color = AppColors.powerUpFastBall
    ..filterQuality = FilterQuality.none
    ..isAntiAlias = false;

  static final Paint _bgGhostBall = Paint()
    ..color = AppColors.powerUpGhostBall
    ..filterQuality = FilterQuality.none
    ..isAntiAlias = false;

  static final Paint _whitePaint = Paint()
    ..color = const Color(0xFFFFFFFF)
    ..filterQuality = FilterQuality.none
    ..isAntiAlias = false;

  static final Paint _flashPaint = Paint()
    ..color = const Color(0xFFFFFFFF)
    ..filterQuality = FilterQuality.none
    ..isAntiAlias = false;

  /// Stroke paint used by the ghost-ball symbol (hollow circle).
  static final Paint _outlineWhitePaint = Paint()
    ..color = const Color(0xFFFFFFFF)
    ..filterQuality = FilterQuality.none
    ..isAntiAlias = false
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1.5;

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    _fallY = position.y;
    add(RectangleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (bloc.state.status != GameStatus.playing) return;

    if (_collected) {
      _flashTimer += dt;
      if (_flashTimer >= GameConstants.powerUpFlashDuration) {
        removeFromParent();
      }
      return;
    }

    _fallY += GameConstants.powerUpFallSpeed * dt;
    _bobTimer += dt;
    final double bobOffset =
        sin(_bobTimer * (2 * pi / GameConstants.powerUpBobPeriod)) *
            GameConstants.powerUpBobAmplitude;
    position.y = _fallY + bobOffset;
  }

  @override
  void render(Canvas canvas) {
    if (_collected) {
      canvas.drawRRect(
        RRect.fromLTRBR(
          0, 0, GameConstants.tileSize, GameConstants.tileSize, _corner,
        ),
        _flashPaint,
      );
      return;
    }
    _drawBackground(canvas);
    _drawSymbol(canvas);
  }

  void _drawBackground(Canvas canvas) {
    canvas.drawRRect(
      RRect.fromLTRBR(
        0, 0, GameConstants.tileSize, GameConstants.tileSize, _corner,
      ),
      _paintForType(_powerUp.type),
    );
  }

  static Paint _paintForType(PowerUpType type) {
    switch (type) {
      case PowerUpType.multiBall:
        return _bgMultiBall;
      case PowerUpType.tripleBall:
        return _bgTripleBall;
      case PowerUpType.slowBall:
        return _bgSlowBall;
      case PowerUpType.narrowPaddle:
        return _bgNarrowPaddle;
      case PowerUpType.fastBall:
        return _bgFastBall;
      case PowerUpType.ghostBall:
        return _bgGhostBall;
    }
  }

  void _drawSymbol(Canvas canvas) {
    switch (_powerUp.type) {
      case PowerUpType.multiBall:
        PowerUpSymbols.drawMultiBall(canvas, _whitePaint);
      case PowerUpType.tripleBall:
        PowerUpSymbols.drawTripleBall(canvas, _whitePaint);
      case PowerUpType.slowBall:
        PowerUpSymbols.drawSlowBall(canvas, _whitePaint);
      case PowerUpType.narrowPaddle:
        PowerUpSymbols.drawNarrowPaddle(canvas, _whitePaint);
      case PowerUpType.fastBall:
        PowerUpSymbols.drawFastBall(canvas, _whitePaint);
      case PowerUpType.ghostBall:
        PowerUpSymbols.drawGhostBall(canvas, _outlineWhitePaint);
    }
  }

  @override
  void onCollisionStart(
    Set<Vector2> intersectionPoints,
    PositionComponent other,
  ) {
    super.onCollisionStart(intersectionPoints, other);
    if (other is PaddleComponent && !_collected) {
      _collected = true;
      _flashTimer = 0;
      bloc.add(PowerUpCollected(powerUpId: _powerUp.id));
    }
  }
}
