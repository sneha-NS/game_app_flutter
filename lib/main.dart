import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:game_app_flutter/HomeScreen.dart';

void main() {
  runApp(const SkyJumpApp());
}

class SkyJumpApp extends StatelessWidget {
  const SkyJumpApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Platform.isIOS
        ? const CupertinoApp(
            debugShowCheckedModeBanner: false,
            home: HomeScreen(),
          )
        : MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              useMaterial3: true,
              colorSchemeSeed: Colors.deepPurple,
            ),
            home: const HomeScreen(),
          );
  }
}
