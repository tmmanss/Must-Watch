import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/services/auth_service.dart';
import '../../data/repositories/movie_repository_impl.dart';
import '../../data/repositories/tv_repository_impl.dart';
import '../../presentation/navigation/main_shell.dart';
import '../../presentation/viewmodels/details_viewmodel.dart';
import '../../presentation/views/auth/login_view.dart';
import '../../presentation/views/auth/register_view.dart';
import '../../presentation/views/details_view.dart';
import '../../presentation/views/home_view.dart';
import '../../presentation/views/search_view.dart';
import '../../presentation/views/settings_view.dart';
import '../../presentation/views/profile/profile_view.dart';

import '../router/route_names.dart';
import '../router/route_paths.dart';

class AppRouter {
  static final _rootNavigatorKey = GlobalKey<NavigatorState>();
  static final _shellNavigatorHomeKey = GlobalKey<NavigatorState>();
  static final _shellNavigatorSearchKey = GlobalKey<NavigatorState>();
  static final _shellNavigatorProfileKey = GlobalKey<NavigatorState>();

  static final authService = AuthService();

  static GoRoute _buildDetailsRoute(String routeName) => GoRoute(
        path: RoutePaths.details,
        name: routeName,
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          final mediaType = state.pathParameters['mediaType']!;

          final movieRepo = context.read<MovieRepositoryImpl>();
          final tvRepo = context.read<TvRepositoryImpl>();

          return ChangeNotifierProvider(
            create: (_) => DetailsViewModel(
              movieRepository: movieRepo,
              tvRepository: tvRepo,
            ),
            child: DetailsView(id: id, mediaType: mediaType),
          );
        },
      );

  static final router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: RoutePaths.home,

    redirect: (context, state) {
      final user = authService.currentUser;
      final loggingIn = state.matchedLocation == RoutePaths.login;
      final registering = state.matchedLocation == RoutePaths.register;

      if (user == null && !loggingIn && !registering) return RoutePaths.login;
      if (user != null && (loggingIn || registering)) return RoutePaths.home;
      return null;
    },

    routes: [
      GoRoute(
        path: RoutePaths.login,
        name: RouteNames.login,
        builder: (context, state) => const LoginView(),
      ),

      GoRoute(
        path: RoutePaths.register,
        name: RouteNames.register,
        builder: (context, state) => const RegisterView(),
      ),

      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            MainShell(navigationShell: navigationShell),
        branches: [
          // HOME
          StatefulShellBranch(
            navigatorKey: _shellNavigatorHomeKey,
            routes: [
              GoRoute(
                path: RoutePaths.home,
                name: RouteNames.home,
                builder: (context, state) => const HomeView(),
                routes: [_buildDetailsRoute(RouteNames.homeDetails)],
              ),
            ],
          ),

          // SEARCH
          StatefulShellBranch(
            navigatorKey: _shellNavigatorSearchKey,
            routes: [
              GoRoute(
                path: RoutePaths.search,
                name: RouteNames.search,
                builder: (context, state) => const SearchView(),
              ),
            ],
          ),

          // PROFILE
          StatefulShellBranch(
            navigatorKey: _shellNavigatorProfileKey,
            routes: [
              GoRoute(
                path: RoutePaths.profile,
                name: RouteNames.profile,
                builder: (context, state) => const ProfileView(),
                routes: [
                  _buildDetailsRoute(RouteNames.profileDetails),
                  GoRoute(
                    path: RoutePaths.settings,
                    name: RouteNames.settings,
                    builder: (context, state) => SettingsView(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
