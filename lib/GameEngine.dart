import 'dart:async';
import 'dart:ui';

class GameEngine {
  double playerY = 0;
  double velocity = 0;
  double gravity = 0.6;
  int score = 0;

  late Timer timer;

  void start(VoidCallback onUpdate, VoidCallback onGameOver) {
    timer = Timer.periodic(const Duration(milliseconds: 16), (_) {
      velocity += gravity;
      playerY += velocity;

      score++;

      if (playerY > 1) {
        stop();
        onGameOver();
      }

      onUpdate();
    });
  }

  void jump() {
    velocity = -10;
  }

  void stop() {
    timer.cancel();
  }
}
