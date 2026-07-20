import 'card_model.dart';

/// Represents a human player.
/// Used in both single-player (one PlayerModel) and
/// local multiplayer (up to 5 PlayerModels).
class PlayerModel {
  final String id;
  final String name;
  final List<CardModel> deck;
  final bool isHost; // multiplayer only — host controls game start
  final bool isConnected; // multiplayer only — tracks disconnect state
  final PlayerStatus status;

  const PlayerModel({
    required this.id,
    required this.name,
    required this.deck,
    this.isHost = false,
    this.isConnected = true,
    this.status = PlayerStatus.active,
  });

  bool get isEliminated => status == PlayerStatus.eliminated;
  bool get hasCards => deck.isNotEmpty;
  int get cardCount => deck.length;

  /// Top card of player's deck — the card currently in play
  CardModel? get currentCard => deck.isNotEmpty ? deck.first : null;

  PlayerModel copyWith({
    String? id,
    String? name,
    List<CardModel>? deck,
    bool? isHost,
    bool? isConnected,
    PlayerStatus? status,
  }) =>
      PlayerModel(
        id: id ?? this.id,
        name: name ?? this.name,
        deck: deck ?? this.deck,
        isHost: isHost ?? this.isHost,
        isConnected: isConnected ?? this.isConnected,
        status: status ?? this.status,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is PlayerModel && other.id == id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'PlayerModel($id, $name, cards: $cardCount)';
}

enum PlayerStatus {
  active,     // still in the game
  eliminated, // ran out of cards
  disconnected, // lost connection in multiplayer
}