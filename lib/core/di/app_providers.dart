import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:provider/provider.dart';

import '../../core/network/dio_client.dart';

import '../../data/datasources/local/watchlist_local_datasource.dart';
import '../../data/datasources/remote/auth_remote_datasource.dart';
import '../../data/datasources/remote/movie_remote_datasource.dart';
import '../../data/datasources/remote/search_remote_datasource.dart';
import '../../data/datasources/remote/tv_remote_datasource.dart';
import '../../data/datasources/remote/watchlist_remote_datasource.dart';

import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/movie_repository_impl.dart';
import '../../data/repositories/review_repository.dart';
import '../../data/repositories/search_repository_impl.dart';
import '../../data/repositories/tv_repository_impl.dart';
import '../../data/repositories/watchlist_repository_impl.dart';

import '../../presentation/viewmodels/app_state_viewmodel.dart';
import '../../presentation/viewmodels/auth_viewmodel.dart';
import '../../presentation/viewmodels/movie_viewmodel.dart';
import '../../presentation/viewmodels/review_viewmodel.dart';
import '../../presentation/viewmodels/search_filter_viewmodel.dart';
import '../../presentation/viewmodels/search_viewmodel.dart';
import '../../presentation/viewmodels/tv_viewmodel.dart';
import '../../presentation/viewmodels/watchlist_viewmodel.dart';

class AppProviders extends StatelessWidget {
  final Widget child;

  const AppProviders({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final dio = DioClient().dio;

    // ─── DataSources ───────────────────────────────────────────────
    final movieRemote = MovieRemoteDataSource(dio);
    final tvRemote = TvRemoteDataSource(dio);
    final searchRemote = SearchRemoteDatasource(dio);
    final authRemote = AuthRemoteDataSource(FirebaseAuth.instance);

    final watchlistLocal = WatchlistLocalDataSourceImpl(Hive.box('watchlist'));
    final watchlistRemote = WatchlistRemoteDataSourceImpl(
      FirebaseFirestore.instance,
    );

    // ─── Repositories ──────────────────────────────────────────────
    final movieRepository = MovieRepositoryImpl(movieRemote);
    final tvRepository = TvRepositoryImpl(tvRemote);
    final searchRepository = SearchRepositoryImpl(searchRemote);
    final authRepository = AuthRepositoryImpl(authRemote);

    final watchlistRepository = WatchlistRepositoryImpl(
      local: watchlistLocal,
      remote: watchlistRemote,
      connectivity: Connectivity(),
    );

    return MultiProvider(
      providers: [
        Provider<MovieRepositoryImpl>(create: (_) => movieRepository),
        Provider<TvRepositoryImpl>(create: (_) => tvRepository),

        ChangeNotifierProvider(create: (_) => MovieViewModel(movieRepository)),
        ChangeNotifierProvider(create: (_) => TvViewModel(tvRepository)),
        ChangeNotifierProvider(
          create: (_) => SearchViewModel(searchRepository),
        ),
        ChangeNotifierProvider(create: (_) => AppStateViewModel()),
        ChangeNotifierProvider(create: (_) => SearchFilterViewModel()),
        ChangeNotifierProvider(
          create: (_) => WatchlistViewModel(
            repository: watchlistRepository,
            auth: FirebaseAuth.instance,
          )..syncFromRemote(),
        ),

        Provider<ReviewRepository>(
          create: (_) => ReviewRepository(FirebaseFirestore.instance),
        ),
        ChangeNotifierProxyProvider<ReviewRepository, ReviewViewModel>(
          create: (ctx) => ReviewViewModel(ctx.read<ReviewRepository>()),
          update: (ctx, repo, prev) => prev ?? ReviewViewModel(repo),
        ),
        ChangeNotifierProvider(create: (_) => AuthViewModel(authRepository)),
      ],
      child: child,
    );
  }
}
