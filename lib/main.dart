import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'core/theme/app_theme.dart';
import 'features/home/home_screen.dart';
import 'features/lobby/lobby_screen.dart';
import 'features/game/reveal_screen.dart';
import 'features/game/discussion_screen.dart';
import 'features/game/voting_screen.dart';
import 'features/game/result_screen.dart';
import 'features/leaderboard/leaderboard_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: MyApp()));
}

final _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/lobby',
      builder: (context, state) {
        final isHost = state.uri.queryParameters['isHost'] == 'true';
        final gameId = state.uri.queryParameters['gameId'];
        return LobbyScreen(isHost: isHost, gameId: gameId);
      },
    ),
    GoRoute(
      path: '/game/reveal',
      builder: (context, state) => const RevealScreen(),
    ),
    GoRoute(
      path: '/game/discussion',
      builder: (context, state) => const DiscussionScreen(),
    ),
    GoRoute(
      path: '/game/voting',
      builder: (context, state) => const VotingScreen(),
    ),
    GoRoute(
      path: '/game/result',
      builder: (context, state) => const ResultScreen(),
    ),
    GoRoute(
      path: '/leaderboard',
      builder: (context, state) => const LeaderboardScreen(),
    ),
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Impostra',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      routerConfig: _router,
    );
  }
}
