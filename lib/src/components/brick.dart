import 'dart:async';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../brick_breaker.dart';
import '../config.dart';

class Brick extends RectangleComponent with HasGameReference<BrickBreaker> {
  final int points;

  Brick({required Vector2 position, this.points = pointsPerBrick})
      : super(
    size: Vector2(brickWidth, brickHeight),
    position: position,
    anchor: Anchor.topLeft,
    paint: Paint()..color = _getColorForPoints(points),
  );

  static Color _getColorForPoints(int points) {
    switch (points) {
      case 10:
        return const Color(0xFFe74c3c); // Red
      case 20:
        return const Color(0xFFf39c12); // Orange
      case 30:
        return const Color(0xFFf1c40f); // Yellow
      case 40:
        return const Color(0xFF2ecc71); // Green
      default:
        return const Color(0xFF3498db); // Blue
    }
  }

  void hit() {
    game.addScore(points);
    removeFromParent();

    // Check if all bricks are destroyed
    game.checkWinCondition();
  }

  @override
  Future<void> onLoad() async {
    await super.onLoad();
  }
}