import 'dart:async';
import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flame/input.dart';
import 'components/components.dart';
import 'config.dart';

class BrickBreaker extends FlameGame with TapDetector {
  late Paddle paddle;
  late Ball ball;
  late ScoreText scoreText;
  int _score = 0;
  int get score => _score;

  List<Brick> bricks = [];

  get mousePosition => null;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Add play area background
    await world.add(PlayArea());

    // Create game objects
    paddle = Paddle();
    ball = Ball();
    scoreText = ScoreText();

    await world.add(paddle);
    await world.add(ball);
    await world.add(scoreText);

    // Create bricks
    createBricks();
  }

  void createBricks() {
    double startX = (gameWidth - (brickColumns * (brickWidth + brickSpacing))) / 2;

    for (int row = 0; row < brickRows; row++) {
      // Different points for different rows
      int points = (brickRows - row) * 10;

      for (int col = 0; col < brickColumns; col++) {
        double brickX = startX + col * (brickWidth + brickSpacing);
        double brickY = brickTopOffset + row * (brickHeight + brickSpacing);

        final brick = Brick(
          position: Vector2(brickX, brickY),
          points: points,
        );

        bricks.add(brick);
        world.add(brick);
      }
    }
  }

  void addScore(int points) {
    _score += points;
  }

  void checkWinCondition() {
    // Simply check if bricks list is empty
    if (bricks.isEmpty) {
      gameOver(win: true);
    }
  }

  void gameOver({bool win = false}) {
    if (win) {
      overlays.add('win');
    } else {
      overlays.add('gameOver');
    }
    ball.isLaunched = false;
  }

  void resetGame() {
    _score = 0;

    // Remove all bricks
    for (var brick in bricks) {
      brick.removeFromParent();
    }
    bricks.clear();

    // Recreate bricks
    createBricks();

    // Reset ball and paddle with correct positions
    ball.reset();
    paddle.position = Vector2(
      (gameWidth / 2) - (paddleWidth / 2),
      gameHeight - paddleHeight - 50,
    );
  }

  @override
  void update(double dt) {
    super.update(dt);

    // Check for brick-ball collisions
    for (int i = bricks.length - 1; i >= 0; i--) {
      final brick = bricks[i];
      if (checkCollision(ball, brick)) {
        brick.hit();
        bricks.removeAt(i);

        // Calculate collision side and bounce accordingly
        double ballLeft = ball.position.x - ball.radius;
        double ballRight = ball.position.x + ball.radius;
        double ballTop = ball.position.y - ball.radius;
        double ballBottom = ball.position.y + ball.radius;

        double brickLeft = brick.position.x;
        double brickRight = brick.position.x + brickWidth;
        double brickTop = brick.position.y;
        double brickBottom = brick.position.y + brickHeight;

        // Calculate overlaps
        double overlapLeft = (ballRight - brickLeft);
        double overlapRight = (brickRight - ballLeft);
        double overlapTop = (ballBottom - brickTop);
        double overlapBottom = (brickBottom - ballTop);

        // Find smallest overlap to determine collision side
        double minOverlap = [overlapLeft, overlapRight, overlapTop, overlapBottom]
            .reduce((a, b) => a < b ? a : b);

        if (minOverlap == overlapLeft || minOverlap == overlapRight) {
          // Horizontal collision
          ball.velocity.x = -ball.velocity.x;
        } else {
          // Vertical collision
          ball.velocity.y = -ball.velocity.y;
        }

        break;
      }
    }
  }

  bool checkCollision(Ball ball, Brick brick) {
    return ball.position.x + ball.radius > brick.position.x &&
        ball.position.x - ball.radius < brick.position.x + brickWidth &&
        ball.position.y + ball.radius > brick.position.y &&
        ball.position.y - ball.radius < brick.position.y + brickHeight;
  }

  @override
  void onTap() {
    super.onTap();
    if (!ball.isLaunched) {
      ball.launch();
    }
  }
}