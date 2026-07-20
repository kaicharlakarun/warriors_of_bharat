import 'package:flutter/material.dart';

/// Design token: all colors in one place.
/// UI never uses raw hex — always references AppColors.
abstract final class AppColors {
  // ── Brand / Primary ──────────────────────────────────────────────────────
  /// Saffron — the warrior color of Bharat. Primary action color.
  static const saffron = Color(0xFFFF9933);
  static const saffronDark = Color(0xFFCC7A00);
  static const saffronLight = Color(0xFFFFB366);
  static const saffronGlow = Color(0x33FF9933); // 20% opacity for glows

  // ── Dark Theme Surfaces ───────────────────────────────────────────────────
  /// Deep obsidian — premium dark background. Not pure black.
  static const backgroundDark = Color(0xFF0A0A0F);
  static const surfaceDark = Color(0xFF12121A);
  static const surfaceElevatedDark = Color(0xFF1C1C28);
  static const surfaceCardDark = Color(0xFF1E1E2E);
  static const borderDark = Color(0xFF2A2A3E);
  static const borderSubtleDark = Color(0xFF1A1A2A);

  // ── Light Theme Surfaces ──────────────────────────────────────────────────
  static const backgroundLight = Color(0xFFF5F0E8); // aged parchment
  static const surfaceLight = Color(0xFFFFFFFF);
  static const surfaceElevatedLight = Color(0xFFFAF7F2);
  static const surfaceCardLight = Color(0xFFFFFFFF);
  static const borderLight = Color(0xFFE0D8CC);
  static const borderSubtleLight = Color(0xFFF0EBE3);

  // ── Semantic: Stats ───────────────────────────────────────────────────────
  /// Win state — stat glows green
  static const statWin = Color(0xFF22C55E);
  static const statWinGlow = Color(0x3322C55E);

  /// Lose state — stat glows red
  static const statLose = Color(0xFFEF4444);
  static const statLoseGlow = Color(0x33EF4444);

  /// Neutral / tie state
  static const statTie = Color(0xFFA855F7);
  static const statTieGlow = Color(0x33A855F7);

  // ── Gold — for premium elements, coins, achievements ─────────────────────
  static const gold = Color(0xFFFFD700);
  static const goldDark = Color(0xFFB8860B);
  static const goldLight = Color(0xFFFFE566);
  static const goldGlow = Color(0x33FFD700);

  // ── Text ──────────────────────────────────────────────────────────────────
  static const textPrimaryDark = Color(0xFFF0EBE3);
  static const textSecondaryDark = Color(0xFF9CA3AF);
  static const textTertiaryDark = Color(0xFF6B7280);
  static const textDisabledDark = Color(0xFF374151);

  static const textPrimaryLight = Color(0xFF1A1208);
  static const textSecondaryLight = Color(0xFF4B3F2F);
  static const textTertiaryLight = Color(0xFF7C6A52);
  static const textDisabledLight = Color(0xFFB8A99A);

  // ── Pack Tier Colors ──────────────────────────────────────────────────────
  static const packFree = Color(0xFF22C55E);     // green — free pack
  static const packCommon = Color(0xFF60A5FA);   // blue — 100 coins
  static const packRare = Color(0xFFA855F7);     // purple — 150 coins
  static const packEpic = Color(0xFFFF9933);     // saffron — 200 coins

  // ── Utility ───────────────────────────────────────────────────────────────
  static const transparent = Colors.transparent;
  static const white = Color(0xFFFFFFFF);
  static const black = Color(0xFF000000);

  // ── Gradient Presets ──────────────────────────────────────────────────────
  static const List<Color> saffronGradient = [saffron, saffronDark];
  static const List<Color> goldGradient = [goldLight, gold, goldDark];
  static const List<Color> cardGradientDark = [surfaceCardDark, surfaceElevatedDark];
  static const List<Color> backgroundGradientDark = [
    Color(0xFF0A0A0F),
    Color(0xFF0F0F1A),
  ];
}