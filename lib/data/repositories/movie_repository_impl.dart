import '../../domain/entities/media_detail.dart';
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

  @override
  Future<MediaDetail> getMovieDetail(int id) async {
    final json = await remoteDataSource.getMovieDetail(id);
    final genres = (json['genres'] as List? ?? [])
        .map((g) => g['name'] as String)
        .toList();
    return MediaDetail(
      id: json['id'] as int,
      title: json['title'] as String? ?? '',
      mediaType: 'movie',
      overview: json['overview'] as String?,
      posterPath: json['poster_path'] as String?,
      backdropPath: json['backdrop_path'] as String?,
      releaseDate: json['release_date'] as String?,
      voteAverage: (json['vote_average'] as num?)?.toDouble(),
      voteCount: json['vote_count'] as int?,
      genres: genres,
      status: json['status'] as String?,
      runtime: json['runtime'] as int?,
    );
  }
}