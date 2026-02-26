import 'package:equatable/equatable.dart';
import 'power_up_type.dart';

enum BrickType { normal, indestructible }

class Brick extends Equatable {
  const Brick({
    required this.id,
    required this.row,
    required this.col,
    required this.health,
    required this.type,
    this.powerUpType,
  });

  final int id;
  final int row;
  final int col;
  final int health;
  final BrickType type;
  final PowerUpType? powerUpType;

  bool get isDestroyed => health <= 0;
  bool get isIndestructible => type == BrickType.indestructible;

  Brick copyWith({
    int? id,
    int? row,
    int? col,
    int? health,
    BrickType? type,
    PowerUpType? powerUpType,
  }) {
    return Brick(
      id: id ?? this.id,
      row: row ?? this.row,
      col: col ?? this.col,
      health: health ?? this.health,
      type: type ?? this.type,
      powerUpType: powerUpType ?? this.powerUpType,
    );
  }

  Brick hit() => copyWith(health: health - 1);

  @override
  List<Object?> get props => [id, row, col, health, type, powerUpType];
}
