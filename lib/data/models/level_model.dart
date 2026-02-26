import '../../domain/entities/brick.dart';
import '../../domain/entities/level.dart';
import '../../domain/entities/power_up_type.dart';

class LevelModel {
  const LevelModel({
    required this.id,
    required this.bricks,
    this.backgroundId = 0,
  });

  factory LevelModel.fromJson(Map<String, dynamic> json) {
    return LevelModel(
      id: json['id'] as int,
      backgroundId: (json['backgroundId'] as int?) ?? 0,
      bricks: List<Map<String, dynamic>>.from(
        json['bricks'] as List<dynamic>,
      ),
    );
  }

  final int id;
  final List<Map<String, dynamic>> bricks;
  final int backgroundId;

  Level toEntity() {
    int idCounter = 0;
    final brickEntities = bricks.map((b) {
      final typeStr = b['type'] as String? ?? 'normal';
      final powerUpStr = b['powerUp'] as String?;

      return Brick(
        id: idCounter++,
        row: b['row'] as int,
        col: b['col'] as int,
        health: b['health'] as int? ?? 1,
        type: typeStr == 'indestructible'
            ? BrickType.indestructible
            : BrickType.normal,
        powerUpType: powerUpStr != null ? _parsePowerUp(powerUpStr) : null,
      );
    }).toList();

    return Level(id: id, bricks: brickEntities, backgroundId: backgroundId);
  }

  static PowerUpType? _parsePowerUp(String value) {
    switch (value) {
      case 'multiBall':
        return PowerUpType.multiBall;
      case 'tripleBall':
        return PowerUpType.tripleBall;
      case 'slowBall':
        return PowerUpType.slowBall;
      case 'narrowPaddle':
        return PowerUpType.narrowPaddle;
      case 'fastBall':
        return PowerUpType.fastBall;
      case 'ghostBall':
        return PowerUpType.ghostBall;
      default:
        return null;
    }
  }
}
