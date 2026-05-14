import 'dart:async';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../brick_breaker.dart';
import '../config.dart';

class Paddle extends RectangleComponent with HasGameReference<BrickBreaker> {
  double _targetX = 0;
  bool _hasValidPosition = false;

  Paddle() : super(paint: Paint()..color = const Color(0xFF00d2ff));

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    size = Vector2(paddleWidth, paddleHeight);
    _targetX = (gameWidth / 2) - (paddleWidth / 2);
    position = Vector2(_targetX, gameHeight - paddleHeight - 50);
    _hasValidPosition = true;
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (!_hasValidPosition) return;

    try {
      final mousePos = game.mousePosition;
      if (mousePos != null && mousePos.x > 0 && mousePos.x < gameWidth) {
        _targetX = mousePos.x - (paddleWidth / 2);

        // Clamp to screen boundaries
        if (_targetX < 0) _targetX = 0;
        if (_targetX > gameWidth - paddleWidth) _targetX = gameWidth - paddleWidth;

        // Smooth movement (optional)
        position.x = _targetX;
      }
    } catch (e) {
      // Keep current position
    }
  }
}