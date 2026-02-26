import 'package:equatable/equatable.dart';

class Paddle extends Equatable {
  const Paddle({
    required this.x,
    required this.y,
    required this.width,
    required this.height,
  });

  final double x;
  final double y;
  final double width;
  final double height;

  Paddle copyWith({
    double? x,
    double? y,
    double? width,
    double? height,
  }) {
    return Paddle(
      x: x ?? this.x,
      y: y ?? this.y,
      width: width ?? this.width,
      height: height ?? this.height,
    );
  }

  double get left => x - width / 2;
  double get right => x + width / 2;

  @override
  List<Object?> get props => [x, y, width, height];
}
