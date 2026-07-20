import 'package:flutter/material.dart';
class LobbyScreen extends StatelessWidget {
  final String roomCode;
  final bool isHost;
  const LobbyScreen({super.key, required this.roomCode, required this.isHost});
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Lobby')));
}
