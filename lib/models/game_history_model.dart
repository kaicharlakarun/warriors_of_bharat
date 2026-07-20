/// Single game record stored in Hive for the history screen.
/// Keeps last 20 games. Oldest deleted when limit reached.
class GameHistoryModel {
  final String id;
  final DateTime playedAt;
  final String packId;
  final String packName;
  final GameHistoryResult result;
  final String difficulty; // 'easy' | 'medium' | 'hard' | 'multiplayer'
  final int totalRounds;
  final int coinsEarned;
  final String opponentName; // 'AI (Easy)' or player name in multiplayer

  const GameHistoryModel({
    required this.id,
    required this.playedAt,
    required this.packId,
    required this.packName,
    required this.result,
    required this.difficulty,
    required this.totalRounds,
    required this.coinsEarned,
    required this.opponentName,
  });

  /// Human-readable time string for display (e.g. "2 hours ago", "Yesterday")
  String get relativeTime {
    final now = DateTime.now();
    final diff = now.difference(playedAt);

    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays == 1) return 'Yesterday';
    if (diff.inDays < 7) return '${diff.inDays} days ago';
    return '${playedAt.day}/${playedAt.month}/${playedAt.year}';
  }

  /// Serialise to Map for Hive storage (manual adapter — no hive_generator)
  Map<String, dynamic> toMap() => {
        'id': id,
        'playedAt': playedAt.millisecondsSinceEpoch,
        'packId': packId,
        'packName': packName,
        'result': result.name,
        'difficulty': difficulty,
        'totalRounds': totalRounds,
        'coinsEarned': coinsEarned,
        'opponentName': opponentName,
      };

  factory GameHistoryModel.fromMap(Map<String, dynamic> map) =>
      GameHistoryModel(
        id: map['id'] as String,
        playedAt: DateTime.fromMillisecondsSinceEpoch(map['playedAt'] as int),
        packId: map['packId'] as String,
        packName: map['packName'] as String,
        result: GameHistoryResult.values.byName(map['result'] as String),
        difficulty: map['difficulty'] as String,
        totalRounds: map['totalRounds'] as int,
        coinsEarned: map['coinsEarned'] as int,
        opponentName: map['opponentName'] as String,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is GameHistoryModel && other.id == id;

  @override
  int get hashCode => id.hashCode;
}

enum GameHistoryResult { win, loss }

extension GameHistoryResultX on GameHistoryResult {
  String get label => switch (this) {
        GameHistoryResult.win => 'Victory',
        GameHistoryResult.loss => 'Defeated',
      };

  bool get isWin => this == GameHistoryResult.win;
}