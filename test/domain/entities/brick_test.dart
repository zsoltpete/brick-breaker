import 'package:brick_breaker/domain/entities/brick.dart';
import 'package:brick_breaker/domain/entities/power_up_type.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Brick', () {
    const brick = Brick(
      id: 1,
      row: 0,
      col: 0,
      health: 2,
      type: BrickType.normal,
    );

    test('given health > 0, when created, then isDestroyed is false', () {
      expect(brick.isDestroyed, isFalse);
    });

    test('given normal brick, when created, then isIndestructible is false', () {
      expect(brick.isIndestructible, isFalse);
    });

    test('given health = 2, when hit once, then health becomes 1', () {
      final hit = brick.hit();
      expect(hit.health, 1);
    });

    test('given health = 1, when hit once, then isDestroyed is true', () {
      const singleHealth = Brick(
        id: 2,
        row: 0,
        col: 1,
        health: 1,
        type: BrickType.normal,
      );
      final destroyed = singleHealth.hit();
      expect(destroyed.isDestroyed, isTrue);
    });

    test('given indestructible brick, when created, then isIndestructible is true', () {
      const indestructible = Brick(
        id: 3,
        row: 0,
        col: 2,
        health: 999,
        type: BrickType.indestructible,
      );
      expect(indestructible.isIndestructible, isTrue);
    });

    test('given brick with powerUp, when copyWith without powerUp, then powerUp unchanged', () {
      const brickWithPowerUp = Brick(
        id: 4,
        row: 1,
        col: 1,
        health: 1,
        type: BrickType.normal,
        powerUpType: PowerUpType.multiBall,
      );
      final copied = brickWithPowerUp.copyWith(health: 2);
      expect(copied.powerUpType, PowerUpType.multiBall);
    });

    test('given two equal bricks, then they are equal via Equatable', () {
      const b1 = Brick(id: 1, row: 0, col: 0, health: 2, type: BrickType.normal);
      const b2 = Brick(id: 1, row: 0, col: 0, health: 2, type: BrickType.normal);
      expect(b1, equals(b2));
    });
  });
}
