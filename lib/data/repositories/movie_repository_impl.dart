import '../../domain/repositories/movie_repository.dart';
import '../datasources/remote/movie_remote_datasource.dart';
import '../models/movie_model/movie_model.dart';

class MovieRepositoryImpl implements MovieRepository {
  final MovieRemoteDataSource remoteDataSource;

  MovieRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<MovieModel>> getPopularMovies() {
    return remoteDataSource.getPopularMovies();
  }

  @override
  Future<List<MovieModel>> getTrendingMovies() {
    return remoteDataSource.getTrendingMovies();
  }

  @override
  Future<List<MovieModel>> getTopRatedMovies() {
    return remoteDataSource.getTopRatedMovies();
  }

  @override
  Future<List<MovieModel>> searchMovies(String query) {
    return remoteDataSource.searchMovies(query);
  }


}