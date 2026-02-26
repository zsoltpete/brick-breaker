import 'package:equatable/equatable.dart';
import 'power_up_type.dart';

class PowerUp extends Equatable {
  const PowerUp({
    required this.id,
    required this.type,
    required this.x,
    required this.y,
  });

  final int id;
  final PowerUpType type;
  final double x;
  final double y;

  PowerUp copyWith({
    int? id,
    PowerUpType? type,
    double? x,
    double? y,
  }) {
    return PowerUp(
      id: id ?? this.id,
      type: type ?? this.type,
      x: x ?? this.x,
      y: y ?? this.y,
    );
  }

  @override
  List<Object?> get props => [id, type, x, y];
}
