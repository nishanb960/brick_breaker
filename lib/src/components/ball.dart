import 'dart:async';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../brick_breaker.dart';
import '../config.dart';

class Ball extends CircleComponent with HasGameReference<BrickBreaker> {
  late Vector2 velocity;
  bool isLaunched = false;

  Ball() : super(radius: ballRadius, paint: Paint()..color = Colors.white);

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    reset();
  }

  void reset() {
    position = Vector2(
      gameWidth / 2,
      gameHeight - paddleHeight - 70,
    );
    velocity = Vector2(ballSpeed, -ballSpeed);
    isLaunched = false;
  }

  void launch() {
    if (!isLaunched) {
      isLaunched = true;
      velocity = Vector2(ballSpeed, -ballSpeed);
    }
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (!isLaunched) return;

    // Update position based on velocity
    position += velocity * dt;

    // Wall collisions (left, right, top)
    if (position.x - radius <= 0) {
      position.x = radius;
      velocity.x = -velocity.x;
    }

    if (position.x + radius >= gameWidth) {
      position.x = gameWidth - radius;
      velocity.x = -velocity.x;
    }

    if (position.y - radius <= 0) {
      position.y = radius;
      velocity.y = -velocity.y;
    }

    // Bottom collision (game over)
    if (position.y + radius >= gameHeight) {
      isLaunched = false;
      game.gameOver();
    }

    // Paddle collision
    final paddle = game.paddle;
    if (position.y + radius >= paddle.position.y &&
        position.y - radius <= paddle.position.y + paddleHeight &&
        position.x + radius >= paddle.position.x &&
        position.x - radius <= paddle.position.x + paddleWidth) {

      // Calculate bounce angle based on where ball hits the paddle
      double hitPosition = (position.x - paddle.position.x) / paddleWidth;
      double angle = (hitPosition - 0.5) * 1.8; // -0.9 to 0.9 radians

      velocity = Vector2(
        ballSpeed * angle,
        -velocity.y.abs(),
      ).normalized() * ballSpeed;

      // Move ball above paddle to prevent multiple collisions
      position.y = paddle.position.y - radius;
    }
  }
}