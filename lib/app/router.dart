import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/favorites/presentation/favorites_screen.dart';
import '../features/discover_photos/presentation/discover_screen.dart';
import '../features/photo_details/presentation/photo_detail_screen.dart';
import '../features/profile/presentation/profile_screen.dart';
import 'main_shell.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'root');
final GlobalKey<NavigatorState> _discoverNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'discover');
final GlobalKey<NavigatorState> _profileNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'profile');

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/discover',
  debugLogDiagnostics: true,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          MainShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          navigatorKey: _discoverNavigatorKey,
          routes: [
            GoRoute(
              path: '/discover',
              name: 'discover',
              builder: (context, state) => const DiscoverScreen(),
              routes: [
                GoRoute(
                  path: 'photo/:id',
                  name: 'photo-detail',
                  builder: (context, state) => PhotoDetailScreen(
                    photoId: state.pathParameters['id']!,
                  ),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _profileNavigatorKey,
          routes: [
            GoRoute(
              path: '/profile',
              name: 'profile',
              builder: (context, state) => const ProfileScreen(),
              routes: [
                GoRoute(
                  path: 'favorites',
                  name: 'favorites-gallery',
                  builder: (context, state) => const FavoritesScreen(),
                  routes: [
                    GoRoute(
                      path: 'photo/:id',
                      name: 'favorites-photo-detail',
                      builder: (context, state) => PhotoDetailScreen(
                        photoId: state.pathParameters['id']!,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
);
