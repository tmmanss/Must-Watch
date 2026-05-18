import '../../data/models/movie_model/movie_model.dart';
import '../../domain/repositories/movie_repository.dart';
import 'base_viewmodel.dart';

class MovieViewModel extends BaseViewModel {
  final MovieRepository repository;

  MovieViewModel(this.repository);

  List<MovieModel> trending = [];
  List<MovieModel> popular = [];
  List<MovieModel> topRated = [];

  Future<void> fetchAll() async {
    await execute(() async {
      final results = await Future.wait([
        repository.getTrendingMovies(),
        repository.getPopularMovies(),
        repository.getTopRatedMovies(),
      ]);

      trending = results[0];
      popular = results[1];
      topRated = results[2];
    });
  }
}
