import 'package:flutter/material.dart';
class GameResultScreen extends StatelessWidget {
  final bool isWin;
  final int coinsEarned;
  final int roundsPlayed;
  const GameResultScreen({super.key, required this.isWin, required this.coinsEarned, required this.roundsPlayed});
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Result')));
}
