import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/devotional/presentation/devotional_screen.dart';
import '../../features/home/presentation/home_scaffold.dart';
import '../../features/reader/presentation/reader_screen.dart';
import '../../features/reading_plan/presentation/reading_plan_screen.dart';
import '../../features/search/presentation/search_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      ShellRoute(
        builder: (context, state, child) => HomeShell(
          location: state.uri.toString(),
          child: child,
        ),
        routes: [
          GoRoute(
            path: '/',
            name: 'reader',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: ReaderScreen(),
            ),
          ),
          GoRoute(
            path: '/search',
            name: 'search',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: SearchScreen(),
            ),
          ),
          GoRoute(
            path: '/devotional',
            name: 'devotional',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: DevotionalScreen(),
            ),
          ),
          GoRoute(
            path: '/plans',
            name: 'plans',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: ReadingPlanScreen(),
            ),
          ),
          GoRoute(
            path: '/settings',
            name: 'settings',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: SettingsScreen(),
            ),
          ),
        ],
      ),
    ],
  );
});
