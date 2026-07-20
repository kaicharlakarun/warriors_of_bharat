import 'card_model.dart';
import 'player_model.dart';

/// Sealed class covers every possible game state.
/// UI switches on this — no boolean flags, no nullable fields, no guessing.
///
/// Usage in UI:
/// ```dart
/// switch (gameState) {
///   case GameIdle() => show home
///   case GameInProgress() => show game board
///   case GameRoundResult() => show round result overlay
///   case GameOver() => navigate to result screen
/// }
/// ```
sealed class GameStateModel {
  const GameStateModel();
}

/// No game active
final class GameIdle extends GameStateModel {
  const GameIdle();
}

/// Game is actively being played
final class GameInProgress extends GameStateModel {
  final List<CardModel> playerDeck;
  final List<CardModel> aiDeck;
  final List<CardModel> poolCards; // cards in pool during a tie
  final CardModel playerCurrentCard;
  final CardModel aiCurrentCard;
  final int roundNumber;
  final bool isPlayerTurn; // always true in single player, rotates in multiplayer
  final String? selectedStatKey; // null until player picks a stat

  const GameInProgress({
    required this.playerDeck,
    required this.aiDeck,
    required this.poolCards,
    required this.playerCurrentCard,
    required this.aiCurrentCard,
    required this.roundNumber,
    required this.isPlayerTurn,
    this.selectedStatKey,
  });

  int get playerCardCount => playerDeck.length;
  int get aiCardCount => aiDeck.length;
  int get totalCards => playerCardCount + aiCardCount + poolCards.length;

  GameInProgress copyWith({
    List<CardModel>? playerDeck,
    List<CardModel>? aiDeck,
    List<CardModel>? poolCards,
    CardModel? playerCurrentCard,
    CardModel? aiCurrentCard,
    int? roundNumber,
    bool? isPlayerTurn,
    String? selectedStatKey,
  }) =>
      GameInProgress(
        playerDeck: playerDeck ?? this.playerDeck,
        aiDeck: aiDeck ?? this.aiDeck,
        poolCards: poolCards ?? this.poolCards,
        playerCurrentCard: playerCurrentCard ?? this.playerCurrentCard,
        aiCurrentCard: aiCurrentCard ?? this.aiCurrentCard,
        roundNumber: roundNumber ?? this.roundNumber,
        isPlayerTurn: isPlayerTurn ?? this.isPlayerTurn,
        selectedStatKey: selectedStatKey ?? this.selectedStatKey,
      );
}

/// Round just completed — show result overlay before next round
final class GameRoundResult extends GameStateModel {
  final GameInProgress previousState;
  final RoundOutcome outcome;
  final String winningStatKey;
  final double playerStatValue;
  final double aiStatValue;
  final PlayerModel? roundWinner; // null on tie

  const GameRoundResult({
    required this.previousState,
    required this.outcome,
    required this.winningStatKey,
    required this.playerStatValue,
    required this.aiStatValue,
    this.roundWinner,
  });
}

/// Game is completely over
final class GameOver extends GameStateModel {
  final bool playerWon;
  final int totalRounds;
  final int coinsEarned;
  final String difficulty;

  const GameOver({
    required this.playerWon,
    required this.totalRounds,
    required this.coinsEarned,
    required this.difficulty,
  });
}

/// Multiplayer specific — waiting for other players
final class GameWaitingForPlayers extends GameStateModel {
  final List<PlayerModel> connectedPlayers;
  final int maxPlayers;

  const GameWaitingForPlayers({
    required this.connectedPlayers,
    required this.maxPlayers,
  });
}

/// A player disconnected mid-game
final class GamePlayerDisconnected extends GameStateModel {
  final GameInProgress lastKnownState;
  final String disconnectedPlayerId;
  final int reconnectWindowSeconds;

  const GamePlayerDisconnected({
    required this.lastKnownState,
    required this.disconnectedPlayerId,
    required this.reconnectWindowSeconds,
  });
}

enum RoundOutcome { playerWins, aiWins, tie }