import 'package:flutter/material.dart';
class GameScreen extends StatelessWidget {
  final String difficulty;
  final List<String> packIds;
  const GameScreen({super.key, required this.difficulty, required this.packIds});
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Game')));
}
