import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:game_app_flutter/GameScreen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final button = Platform.isIOS
        ? CupertinoButton.filled(
            child: const Text("Start Game"),
            onPressed: () {
              Navigator.push(
                context,
                CupertinoPageRoute(builder: (_) => const GameScreen()),
              );
            },
          )
        : FilledButton(
            child: const Text("Start Game"),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const GameScreen()),
              );
            },
          );

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple, Colors.indigo],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Card(
            elevation: 10,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Sky Jump",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "Tap to jump\nAvoid obstacles",
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  button,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
