/// Represents a themed card pack (e.g. Maurya Empire, Maratha Warriors).
///
/// PackModel is immutable — unlock state is tracked separately
/// in PackRepository via Hive, not inside this model.
/// This keeps models pure and free of storage concerns.
class PackModel {
  final String id;
  final String name;
  final String description;
  final String coverImagePath;
  final int coinCost; // 0 = free
  final PackTier tier;
  final List<String> cardIds; // ordered list of card IDs in this pack

  const PackModel({
    required this.id,
    required this.name,
    required this.description,
    required this.coverImagePath,
    required this.coinCost,
    required this.tier,
    required this.cardIds,
  });

  bool get isFree => coinCost == 0;

  /// Total cards in this pack
  int get cardCount => cardIds.length;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is PackModel && other.id == id;

  @override
  int get hashCode => id.hashCode;
}

/// Tier determines badge color on pack tile.
/// Free → green, Common → blue, Rare → purple, Epic → saffron
enum PackTier { free, common, rare, epic }

extension PackTierX on PackTier {
  int get defaultCost => switch (this) {
        PackTier.free => 0,
        PackTier.common => 100,
        PackTier.rare => 150,
        PackTier.epic => 200,
      };

  String get label => switch (this) {
        PackTier.free => 'Free',
        PackTier.common => '100 Coins',
        PackTier.rare => '150 Coins',
        PackTier.epic => '200 Coins',
      };
}