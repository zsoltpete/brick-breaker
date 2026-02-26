import 'package:equatable/equatable.dart';
import 'brick.dart';

class Level extends Equatable {
  const Level({
    required this.id,
    required this.bricks,
    this.backgroundId = 0,
  });

  final int id;
  final List<Brick> bricks;
  final int backgroundId;

  List<Brick> get activeBricks =>
      bricks.where((b) => !b.isDestroyed).toList();

  bool get isCleared => bricks
      .where((b) => !b.isIndestructible)
      .every((b) => b.isDestroyed);

  @override
  List<Object?> get props => [id, bricks, backgroundId];
}
