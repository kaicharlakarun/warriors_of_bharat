/// Represents a single warrior trump card.
///
/// [stats] uses a Map so the same widget renders any theme —
/// warriors, animals, planets — without changing a single line of UI code.
/// Key = stat label, Value = numeric value for comparison.
class CardModel {
  final String id;
  final String name;
  final String packId;
  final String imagePath;
  final String bio; // 2-3 line historical description shown in collection
  final Map<String, double> stats;
  final CardRarity rarity;

  const CardModel({
    required this.id,
    required this.name,
    required this.packId,
    required this.imagePath,
    required this.bio,
    required this.stats,
    this.rarity = CardRarity.common,
  });

  /// Returns the highest stat value this card has.
  /// Used by Medium AI to pick its best stat.
  double get highestStatValue =>
      stats.values.reduce((a, b) => a > b ? a : b);

  /// Returns the stat key with the highest value.
  String get bestStatKey =>
      stats.entries.reduce((a, b) => a.value > b.value ? a : b).key;

  /// Returns difference between this card's stat and opponent's for Hard AI.
  double statAdvantageOver(CardModel opponent, String statKey) {
    final mine = stats[statKey] ?? 0;
    final theirs = opponent.stats[statKey] ?? 0;
    return mine - theirs;
  }

  /// Compares a specific stat against another card.
  /// Returns positive if this card wins, negative if loses, 0 if tie.
  double compareStatWith(CardModel other, String statKey) {
    final mine = stats[statKey] ?? 0;
    final theirs = other.stats[statKey] ?? 0;
    return mine - theirs;
  }

  @override
  String toString() => 'CardModel($id, $name)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is CardModel && other.id == id;

  @override
  int get hashCode => id.hashCode;
}

/// Rarity tier affects card border color in UI.
/// Common → blue, Rare → purple, Epic → saffron/gold
enum CardRarity { common, rare, epic }

extension CardRarityX on CardRarity {
  String get label => switch (this) {
        CardRarity.common => 'Common',
        CardRarity.rare => 'Rare',
        CardRarity.epic => 'Epic',
      };
}