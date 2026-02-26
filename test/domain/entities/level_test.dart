import 'package:brick_breaker/domain/entities/brick.dart';
import 'package:brick_breaker/domain/entities/level.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Level', () {
    final normalBricks = [
      const Brick(id: 0, row: 0, col: 0, health: 1, type: BrickType.normal),
      const Brick(id: 1, row: 0, col: 1, health: 1, type: BrickType.normal),
    ];

    test('given all normal bricks intact, when isCleared checked, then false', () {
      final level = Level(id: 1, bricks: normalBricks);
      expect(level.isCleared, isFalse);
    });

    test('given all normal bricks destroyed, when isCleared checked, then true', () {
      final destroyedBricks = normalBricks.map((b) => b.hit()).toList();
      final level = Level(id: 1, bricks: destroyedBricks);
      expect(level.isCleared, isTrue);
    });

    test('given indestructible and normal bricks, when only normal destroyed, then isCleared is true', () {
      final bricks = [
        const Brick(id: 0, row: 0, col: 0, health: 0, type: BrickType.normal),
        const Brick(id: 1, row: 0, col: 1, health: 999, type: BrickType.indestructible),
      ];
      final level = Level(id: 1, bricks: bricks);
      expect(level.isCleared, isTrue);
    });

    test('given bricks with destroyed ones, when activeBricks called, then only active returned', () {
      final bricks = [
        const Brick(id: 0, row: 0, col: 0, health: 1, type: BrickType.normal),
        const Brick(id: 1, row: 0, col: 1, health: 0, type: BrickType.normal),
      ];
      final level = Level(id: 1, bricks: bricks);
      expect(level.activeBricks.length, 1);
      expect(level.activeBricks.first.id, 0);
    });
  });
}
