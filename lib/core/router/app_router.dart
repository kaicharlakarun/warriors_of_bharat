import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// Screens — imported lazily to keep startup time fast
import '../../ui/screens/splash/splash_screen.dart';
import '../../ui/screens/onboarding/onboarding_screen.dart';
import '../../ui/screens/home/home_screen.dart';
import '../../ui/screens/game/game_screen.dart';
import '../../ui/screens/game/game_result_screen.dart';
import '../../ui/screens/collection/collection_screen.dart';
import '../../ui/screens/packs/pack_store_screen.dart';
import '../../ui/screens/daily_challenge/daily_challenge_screen.dart';
import '../../ui/screens/achievements/achievements_screen.dart';
import '../../ui/screens/history/history_screen.dart';
import '../../ui/screens/multiplayer/multiplayer_home_screen.dart';
import '../../ui/screens/multiplayer/create_room_screen.dart';
import '../../ui/screens/multiplayer/join_room_screen.dart';
import '../../ui/screens/multiplayer/lobby_screen.dart';
import '../../ui/screens/multiplayer/multiplayer_game_screen.dart';
import '../../ui/screens/settings/settings_screen.dart';

/// All route paths in one place — no magic strings at call sites.
abstract final class AppRoutes {
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const home = '/home';
  static const game = '/game';
  static const gameResult = '/game/result';
  static const collection = '/collection';
  static const packStore = '/packs';
  static const dailyChallenge = '/daily-challenge';
  static const achievements = '/achievements';
  static const history = '/history';
  static const multiplayerHome = '/multiplayer';
  static const createRoom = '/multiplayer/create';
  static const joinRoom = '/multiplayer/join';
  static const lobby = '/multiplayer/lobby';
  static const multiplayerGame = '/multiplayer/game';
  static const settings = '/settings';
}

final appRouter = GoRouter(
  initialLocation: AppRoutes.splash,
  debugLogDiagnostics: false,
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      pageBuilder: (context, state) => _fadePage(
        key: state.pageKey,
        child: const SplashScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.onboarding,
      pageBuilder: (context, state) => _slidePage(
        key: state.pageKey,
        child: const OnboardingScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.home,
      pageBuilder: (context, state) => _fadePage(
        key: state.pageKey,
        child: const HomeScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.game,
      pageBuilder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;
        return _slidePage(
          key: state.pageKey,
          child: GameScreen(
            difficulty: extra?['difficulty'] ?? 'medium',
            packIds: List<String>.from(extra?['packIds'] ?? ['maurya_empire']),
          ),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.gameResult,
      pageBuilder: (context, state) {
        final extra = state.extra as Map<String, dynamic>;
        return _slidePage(
          key: state.pageKey,
          child: GameResultScreen(
            isWin: extra['isWin'] as bool,
            coinsEarned: extra['coinsEarned'] as int,
            roundsPlayed: extra['roundsPlayed'] as int,
          ),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.collection,
      pageBuilder: (context, state) => _slidePage(
        key: state.pageKey,
        child: const CollectionScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.packStore,
      pageBuilder: (context, state) => _slidePage(
        key: state.pageKey,
        child: const PackStoreScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.dailyChallenge,
      pageBuilder: (context, state) => _slidePage(
        key: state.pageKey,
        child: const DailyChallengeScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.achievements,
      pageBuilder: (context, state) => _slidePage(
        key: state.pageKey,
        child: const AchievementsScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.history,
      pageBuilder: (context, state) => _slidePage(
        key: state.pageKey,
        child: const HistoryScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.multiplayerHome,
      pageBuilder: (context, state) => _slidePage(
        key: state.pageKey,
        child: const MultiplayerHomeScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.createRoom,
      pageBuilder: (context, state) => _slidePage(
        key: state.pageKey,
        child: const CreateRoomScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.joinRoom,
      pageBuilder: (context, state) => _slidePage(
        key: state.pageKey,
        child: const JoinRoomScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.lobby,
      pageBuilder: (context, state) {
        final extra = state.extra as Map<String, dynamic>;
        return _slidePage(
          key: state.pageKey,
          child: LobbyScreen(
            roomCode: extra['roomCode'] as String,
            isHost: extra['isHost'] as bool,
          ),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.multiplayerGame,
      pageBuilder: (context, state) => _slidePage(
        key: state.pageKey,
        child: const MultiplayerGameScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.settings,
      pageBuilder: (context, state) => _slidePage(
        key: state.pageKey,
        child: const SettingsScreen(),
      ),
    ),
  ],
  errorBuilder: (context, state) => Scaffold(
    body: Center(
      child: Text('Route not found: ${state.uri}'),
    ),
  ),
);

// ── Page transition helpers ────────────────────────────────────────────────
CustomTransitionPage<void> _fadePage({
  required LocalKey key,
  required Widget child,
}) =>
    CustomTransitionPage<void>(
      key: key,
      child: child,
      transitionDuration: const Duration(milliseconds: 400),
      transitionsBuilder: (context, animation, secondaryAnimation, child) =>
          FadeTransition(opacity: animation, child: child),
    );

CustomTransitionPage<void> _slidePage({
  required LocalKey key,
  required Widget child,
}) =>
    CustomTransitionPage<void>(
      key: key,
      child: child,
      transitionDuration: const Duration(milliseconds: 300),
      transitionsBuilder: (context, animation, secondaryAnimation, child) =>
          SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(1, 0),
          end: Offset.zero,
        ).animate(CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        )),
        child: child,
      ),
    );