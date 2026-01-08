import 'package:flutter/material.dart';
import 'package:game_app_flutter/GameEngine.dart';
import 'package:game_app_flutter/GameOverScreen.dart';


class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final engine = GameEngine();

  @override
  void initState() {
    super.initState();
    engine.start(
      () => setState(() {}),
      () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => GameOverScreen(score: engine.score),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    engine.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: engine.jump,
        child: Container(
          color: Colors.lightBlueAccent,
          child: Stack(
            children: [
              Align(
                alignment: Alignment(0, engine.playerY),
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: const BoxDecoration(
                    color: Colors.orange,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Positioned(
                top: 40,
                left: 20,
                child: Text(
                  "Score: ${engine.score}",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
