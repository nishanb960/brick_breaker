import 'dart:async';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../brick_breaker.dart';
import '../config.dart';

class PlayArea extends RectangleComponent with HasGameReference<BrickBreaker> {
  PlayArea() : super(paint: Paint()..color = const Color(0xFF1a1a2e));

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    size = Vector2(gameWidth, gameHeight);
    position = Vector2.zero();
  }
}