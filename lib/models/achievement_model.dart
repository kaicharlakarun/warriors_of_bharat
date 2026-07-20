/// Defines a single achievement with its unlock condition and progress.
///
/// Progress tracking is done externally in AchievementService.
/// This model is purely definitional + display data.
class AchievementModel {
  final String id;
  final String title;
  final String description;
  final String iconAsset;
  final AchievementType type;
  final int targetValue; // value needed to unlock (e.g. 7 for 7-day streak)
  final int currentValue; // current progress toward target
  final bool isUnlocked;

  const AchievementModel({
    required this.id,
    required this.title,
    required this.description,
    required this.iconAsset,
    required this.type,
    required this.targetValue,
    this.currentValue = 0,
    this.isUnlocked = false,
  });

  double get progressPercent =>
      (currentValue / targetValue).clamp(0.0, 1.0);

  AchievementModel copyWith({
    int? currentValue,
    bool? isUnlocked,
  }) =>
      AchievementModel(
        id: id,
        title: title,
        description: description,
        iconAsset: iconAsset,
        type: type,
        targetValue: targetValue,
        currentValue: currentValue ?? this.currentValue,
        isUnlocked: isUnlocked ?? this.isUnlocked,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is AchievementModel && other.id == id;

  @override
  int get hashCode => id.hashCode;
}

enum AchievementType {
  firstWin,         // Win your first game
  packCollector,    // Unlock N packs
  dailyStreak,      // Login N days in a row
  coinHoarder,      // Accumulate N coins at once
  hardModeHero,     // Beat AI on Hard
  multiplayerWin,   // Win a local multiplayer game
  challengeStreak,  // Complete N daily challenges
}

/// All achievements defined in one place.
/// AchievementService reads this list and tracks progress.
abstract final class AppAchievements {
  static const all = [
    AchievementModel(
      id: 'first_blood',
      title: 'First Blood',
      description: 'Win your first game',
      iconAsset: 'assets/images/ui/achievement_sword.png',
      type: AchievementType.firstWin,
      targetValue: 1,
    ),
    AchievementModel(
      id: 'pack_collector',
      title: 'Pack Collector',
      description: 'Unlock 3 card packs',
      iconAsset: 'assets/images/ui/achievement_pack.png',
      type: AchievementType.packCollector,
      targetValue: 3,
    ),
    AchievementModel(
      id: 'daily_warrior',
      title: 'Daily Warrior',
      description: 'Complete 7 daily challenges',
      iconAsset: 'assets/images/ui/achievement_calendar.png',
      type: AchievementType.challengeStreak,
      targetValue: 7,
    ),
    AchievementModel(
      id: 'coin_hoarder',
      title: 'Coin Hoarder',
      description: 'Accumulate 500 coins at once',
      iconAsset: 'assets/images/ui/achievement_coin.png',
      type: AchievementType.coinHoarder,
      targetValue: 500,
    ),
    AchievementModel(
      id: 'hard_mode_hero',
      title: 'Hard Mode Hero',
      description: 'Beat AI on Hard difficulty',
      iconAsset: 'assets/images/ui/achievement_shield.png',
      type: AchievementType.hardModeHero,
      targetValue: 1,
    ),
    AchievementModel(
      id: 'multiplayer_king',
      title: 'Multiplayer King',
      description: 'Win a local multiplayer game',
      iconAsset: 'assets/images/ui/achievement_crown.png',
      type: AchievementType.multiplayerWin,
      targetValue: 1,
    ),
    AchievementModel(
      id: 'streak_warrior',
      title: 'Streak Warrior',
      description: 'Login 7 days in a row',
      iconAsset: 'assets/images/ui/achievement_fire.png',
      type: AchievementType.dailyStreak,
      targetValue: 7,
    ),
  ];
}