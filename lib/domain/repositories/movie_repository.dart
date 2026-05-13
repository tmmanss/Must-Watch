import '../../data/models/movie_model/movie_model.dart';

abstract class MovieRepository {
  Future<List<MovieModel>> getPopularMovies();
  Future<List<MovieModel>> getTrendingMovies();
  Future<List<MovieModel>> getTopRatedMovies();
  Future<List<MovieModel>> searchMovies(String query);

}