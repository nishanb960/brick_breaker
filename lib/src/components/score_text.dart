import 'dart:async';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../brick_breaker.dart';

class ScoreText extends TextComponent with HasGameReference<BrickBreaker> {
  ScoreText() : super(
    text: 'Score: 0',
    textRenderer: TextPaint(
      style: const TextStyle(
        fontSize: 30,
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
    ),
  );

  @override
  FutureOr<void> onLoad() async {
    super.onLoad();
    position = Vector2(20, 20);
  }

  @override
  void update(double dt) {
    super.update(dt);
    text = 'Score: ${game.score}';
  }
}