import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Typography design tokens.
/// Cinzel → display/titles (historical premium feel)
/// Inter  → body/stats/UI (clean readability)
abstract final class AppTypography {
  // ── Font Families ─────────────────────────────────────────────────────────
  static const _cinzel = 'Cinzel';
  static const _inter = 'Inter';

  // ── Display — Cinzel, used for screen titles, warrior names ──────────────
  static const displayLarge = TextStyle(
    fontFamily: _cinzel,
    fontSize: 32,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.5,
    height: 1.2,
  );

  static const displayMedium = TextStyle(
    fontFamily: _cinzel,
    fontSize: 26,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.2,
    height: 1.2,
  );

  static const displaySmall = TextStyle(
    fontFamily: _cinzel,
    fontSize: 20,
    fontWeight: FontWeight.w600,
    letterSpacing: 1.0,
    height: 1.3,
  );

  // ── Titles — Cinzel, for card names, pack names ───────────────────────────
  static const titleLarge = TextStyle(
    fontFamily: _cinzel,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.8,
    height: 1.3,
  );

  static const titleMedium = TextStyle(
    fontFamily: _cinzel,
    fontSize: 15,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.6,
    height: 1.4,
  );

  static const titleSmall = TextStyle(
    fontFamily: _cinzel,
    fontSize: 13,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
    height: 1.4,
  );

  // ── Body — Inter, for stats, descriptions, UI labels ─────────────────────
  static const bodyLarge = TextStyle(
    fontFamily: _inter,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.1,
    height: 1.5,
  );

  static const bodyMedium = TextStyle(
    fontFamily: _inter,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.1,
    height: 1.5,
  );

  static const bodySmall = TextStyle(
    fontFamily: _inter,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.2,
    height: 1.5,
  );

  // ── Labels — Inter Medium, for buttons, stat labels, badges ──────────────
  static const labelLarge = TextStyle(
    fontFamily: _inter,
    fontSize: 15,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
    height: 1.2,
  );

  static const labelMedium = TextStyle(
    fontFamily: _inter,
    fontSize: 13,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.4,
    height: 1.2,
  );

  static const labelSmall = TextStyle(
    fontFamily: _inter,
    fontSize: 11,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
    height: 1.2,
  );

  // ── Stat Numbers — Inter Bold, for card stat values ───────────────────────
  static const statValue = TextStyle(
    fontFamily: _inter,
    fontSize: 18,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
    height: 1.0,
  );

  static const statValueLarge = TextStyle(
    fontFamily: _inter,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
    height: 1.0,
  );

  static const statLabel = TextStyle(
    fontFamily: _inter,
    fontSize: 10,
    fontWeight: FontWeight.w500,
    letterSpacing: 1.0,
    height: 1.2,
  );

  // ── Coin Display ──────────────────────────────────────────────────────────
  static const coinValue = TextStyle(
    fontFamily: _inter,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.2,
    color: AppColors.gold,
  );
}