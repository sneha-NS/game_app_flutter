import 'package:flutter/material.dart';
import 'package:game_app_flutter/GameScreen.dart';

class GameOverScreen extends StatelessWidget {
  final int score;

  const GameOverScreen({super.key, required this.score});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Card(
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Game Over",
                  style: TextStyle(fontSize: 28),
                ),
                const SizedBox(height: 16),
                Text(
                  "Score: $score",
                  style: const TextStyle(fontSize: 20),
                ),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const GameScreen(),
                      ),
                    );
                  },
                  child: const Text("Play Again"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
