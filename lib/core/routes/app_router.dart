import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../presentation/screens/auth/welcome_screen.dart';
import '../../presentation/screens/auth/gender_selection_screen.dart';
import '../../presentation/screens/auth/age_selection_screen.dart';
import '../../presentation/screens/games/game_screen.dart';
import '../../presentation/screens/main/main_navigation.dart';
import '../../presentation/screens/room/room_detail_screen.dart';
import '../../data/models/room_model.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: '/gender-selection',
        builder: (context, state) => const GenderSelectionScreen(),
      ),
      GoRoute(
        path: '/age-selection',
        builder: (context, state) => const AgeSelectionScreen(),
      ),
      GoRoute(
        path: '/main',
        builder: (context, state) => const MainNavigation(),
      ),
      GoRoute(
        path: '/room/:id',
        builder: (context, state) {
          final room = state.extra as RoomModel;
          return RoomDetailScreen(room: room);
        },
      ),
      GoRoute(
        path: '/games',
        builder: (context, state) => const GamesScreen(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Page not found: ${state.uri}'),
      ),
    ),
  );
}