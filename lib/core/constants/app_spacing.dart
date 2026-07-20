/// Spatial design tokens — all spacing, radius, elevation values.
/// Use these instead of raw doubles everywhere in the UI.
abstract final class AppSpacing {
  // ── Base spacing scale (4pt grid) ────────────────────────────────────────
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
  static const double huge = 48;
  static const double massive = 64;

  // ── Border Radius ────────────────────────────────────────────────────────
  static const double radiusXs = 4;
  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;
  static const double radiusXl = 20;
  static const double radiusXxl = 24;
  static const double radiusRound = 100; // pill shape

  // ── Card Dimensions ───────────────────────────────────────────────────────
  static const double cardWidth = 200;
  static const double cardHeight = 300;
  static const double cardAspectRatio = 200 / 300; // 2:3

  // ── Icon Sizes ────────────────────────────────────────────────────────────
  static const double iconSm = 16;
  static const double iconMd = 20;
  static const double iconLg = 24;
  static const double iconXl = 32;

  // ── Button Heights ────────────────────────────────────────────────────────
  static const double buttonHeightSm = 40;
  static const double buttonHeightMd = 48;
  static const double buttonHeightLg = 56;

  // ── Screen Padding ────────────────────────────────────────────────────────
  static const double screenPaddingH = 20; // horizontal
  static const double screenPaddingV = 16; // vertical
}

/// Animation duration tokens. Consistent motion across the app.
abstract final class AppDurations {
  static const fast = Duration(milliseconds: 150);
  static const normal = Duration(milliseconds: 250);
  static const slow = Duration(milliseconds: 400);
  static const cardFlip = Duration(milliseconds: 500);
  static const pageTransition = Duration(milliseconds: 300);
  static const celebration = Duration(milliseconds: 800);
  static const countDown = Duration(seconds: 1);
}