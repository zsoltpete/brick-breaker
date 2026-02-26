import 'package:equatable/equatable.dart';

class Ball extends Equatable {
  const Ball({
    required this.id,
    required this.x,
    required this.y,
    required this.velocityX,
    required this.velocityY,
    required this.radius,
    this.isGhost = false,
  });

  final int id;
  final double x;
  final double y;
  final double velocityX;
  final double velocityY;
  final double radius;

  /// When true the ball passes through bricks without bouncing.
  /// Bricks are still destroyed on contact.
  final bool isGhost;

  Ball copyWith({
    int? id,
    double? x,
    double? y,
    double? velocityX,
    double? velocityY,
    double? radius,
    bool? isGhost,
  }) {
    return Ball(
      id: id ?? this.id,
      x: x ?? this.x,
      y: y ?? this.y,
      velocityX: velocityX ?? this.velocityX,
      velocityY: velocityY ?? this.velocityY,
      radius: radius ?? this.radius,
      isGhost: isGhost ?? this.isGhost,
    );
  }

  @override
  List<Object?> get props => [id, x, y, velocityX, velocityY, radius, isGhost];
}
