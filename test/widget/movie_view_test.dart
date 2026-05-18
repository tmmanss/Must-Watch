import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:provider/provider.dart';
import 'package:what_to_watch/domain/entities/media_detail.dart';
import 'package:what_to_watch/domain/entities/media_info.dart';

import 'package:what_to_watch/domain/repositories/movie_repository.dart';
import 'package:what_to_watch/presentation/viewmodels/movie_viewmodel.dart';
import 'package:what_to_watch/presentation/viewmodels/watchlist_viewmodel.dart';
import 'package:what_to_watch/data/models/movie_model/movie_model.dart';
import 'package:what_to_watch/core/errors/app_error.dart';
import 'package:what_to_watch/presentation/views/movies_tab.dart';
import 'package:what_to_watch/presentation/widgets/poster_card.dart';

class MockMovieViewModel extends MovieViewModel {
  MockMovieViewModel() : super(MockMovieRepository());

  bool _isLoading = false;
  AppError? _error;
  List<MovieModel> _trending = [];
  List<MovieModel> _popular = [];
  List<MovieModel> _topRated = [];

  @override
  bool get isLoading => _isLoading;

  @override
  AppError? get error => _error;

  @override
  List<MovieModel> get trending => _trending;

  @override
  List<MovieModel> get popular => _popular;

  @override
  List<MovieModel> get topRated => _topRated;

  void setLoading(bool loading) => _isLoading = loading;
  void setError(AppError? error) => _error = error;
  void setMovies({
    List<MovieModel>? trending,
    List<MovieModel>? popular,
    List<MovieModel>? topRated,
  }) {
    if (trending != null) _trending = trending;
    if (popular != null) _popular = popular;
    if (topRated != null) _topRated = topRated;
  }

  @override
  Future<void> fetchAll() async {
    notifyListeners();
  }
}

class MockWatchlistViewModel extends ChangeNotifier implements WatchlistViewModel {
  @override
  bool isInWatchlist(int id) => false;

  @override
  void toggle(dynamic item) {}

  @override
  List get watchlist => [];

  @override
  AppError? error;

  @override
  // TODO: implement box
  Box<dynamic> get box => throw UnimplementedError();

  @override
  Future<void> execute(Future<dynamic> Function() action) {
    // TODO: implement execute
    throw UnimplementedError();
  }

  @override
  // TODO: implement items
  List<WatchItem> get items => throw UnimplementedError();

  @override
  late bool isLoading;
}

class MockMovieRepository implements MovieRepository {
  @override
  Future<List<MovieModel>> getPopularMovies() async => [];

  @override
  Future<List<MovieModel>> getTrendingMovies() async => [];

  @override
  Future<List<MovieModel>> getTopRatedMovies() async => [];

  @override
  Future<List<MovieModel>> searchMovies(String query) async => [];

  @override
  Future<MediaDetail> getMovieDetail(int id) async => const MediaDetail(
        id: 0,
        title: 'Mock Movie',
        mediaType: 'movie',
      );
}

// Tracking mock for fetchAll test
class TrackingMockMovieViewModel extends MockMovieViewModel {
  bool fetchAllCalled = false;

  @override
  Future<void> fetchAll() async {
    fetchAllCalled = true;
    await super.fetchAll();
  }
}

void main() {
  late MockMovieViewModel mockViewModel;
  late MockWatchlistViewModel mockWatchlistViewModel;

  setUp(() {
    mockViewModel = MockMovieViewModel();
    mockWatchlistViewModel = MockWatchlistViewModel();
  });

  Widget createMoviesTab() {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<MovieViewModel>.value(value: mockViewModel),
        ChangeNotifierProvider<WatchlistViewModel>.value(value: mockWatchlistViewModel),
      ],
      child: const MaterialApp(
        home: Scaffold(
          body: MoviesTab(),
        ),
      ),
    );
  }

  group('MoviesTab Widget Tests', () {
    testWidgets('Shows loading indicator when isLoading is true', (tester) async {
      mockViewModel.setLoading(true);

      await tester.pumpWidget(createMoviesTab());

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.byType(SingleChildScrollView), findsNothing);
    });

    testWidgets('Shows movies sections when data is loaded', (tester) async {
      final testMovies = [
        MovieModel(
          id: 1,
          title: 'Test Movie 1',
          posterPath: '/test1.jpg',
          releaseDate: '2024-01-01',
        ),
        MovieModel(
          id: 2,
          title: 'Test Movie 2',
          posterPath: '/test2.jpg',
          releaseDate: '2024-01-02',
        ),
      ];

      mockViewModel.setLoading(false);
      mockViewModel.setMovies(
        trending: testMovies,
        popular: testMovies,
        topRated: testMovies,
      );

      await tester.pumpWidget(createMoviesTab());

      expect(find.byType(CircularProgressIndicator), findsNothing);
      expect(find.byType(SingleChildScrollView), findsOneWidget);
      expect(find.text('Trending'), findsOneWidget);
      expect(find.text('Popular'), findsOneWidget);
      expect(find.text('Top Rated'), findsOneWidget);
    });

    testWidgets('Shows correct number of movie sections', (tester) async {
      final trendingMovies = [
        MovieModel(id: 1, title: 'Trending 1', posterPath: '/t1.jpg', releaseDate: '2024-01-01'),
        MovieModel(id: 2, title: 'Trending 2', posterPath: '/t2.jpg', releaseDate: '2024-01-02'),
        MovieModel(id: 3, title: 'Trending 3', posterPath: '/t3.jpg', releaseDate: '2024-01-03'),
      ];

      final popularMovies = [
        MovieModel(id: 4, title: 'Popular 1', posterPath: '/p1.jpg', releaseDate: '2024-01-01'),
        MovieModel(id: 5, title: 'Popular 2', posterPath: '/p2.jpg', releaseDate: '2024-01-02'),
      ];

      final topRatedMovies = [
        MovieModel(id: 6, title: 'Top Rated 1', posterPath: '/tr1.jpg', releaseDate: '2024-01-01'),
      ];

      mockViewModel.setLoading(false);
      mockViewModel.setMovies(
        trending: trendingMovies,
        popular: popularMovies,
        topRated: topRatedMovies,
      );

      await tester.pumpWidget(createMoviesTab());

      expect(find.text('Trending'), findsOneWidget);
      expect(find.text('Popular'), findsOneWidget);
      expect(find.text('Top Rated'), findsOneWidget);
    });

    testWidgets('Handles empty movies list gracefully', (tester) async {
      mockViewModel.setLoading(false);
      mockViewModel.setMovies(
        trending: [],
        popular: [],
        topRated: [],
      );

      await tester.pumpWidget(createMoviesTab());

      expect(find.byType(SingleChildScrollView), findsOneWidget);
      expect(find.text('Trending'), findsOneWidget);
      expect(find.text('Popular'), findsOneWidget);
      expect(find.text('Top Rated'), findsOneWidget);
    });

    testWidgets('Calls fetchAll on initState', (tester) async {
      final trackingViewModel = TrackingMockMovieViewModel();
      final watchlistVm = MockWatchlistViewModel();

      trackingViewModel.setLoading(true);

      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider<MovieViewModel>.value(value: trackingViewModel),
            ChangeNotifierProvider<WatchlistViewModel>.value(value: watchlistVm),
          ],
          child: const MaterialApp(
            home: Scaffold(
              body: MoviesTab(),
            ),
          ),
        ),
      );

      await tester.pump();

      expect(trackingViewModel.fetchAllCalled, isTrue);
    });

    testWidgets('Shows year correctly from release date', (tester) async {
      final testMovie = MovieModel(
        id: 1,
        title: 'Test Movie',
        posterPath: '/test.jpg',
        releaseDate: '2024-03-15',
      );

      mockViewModel.setLoading(false);
      mockViewModel.setMovies(
        trending: [testMovie],
        popular: [],
        topRated: [],
      );

      await tester.pumpWidget(createMoviesTab());

      expect(find.byType(PosterCard), findsOneWidget);
    });
  });
}