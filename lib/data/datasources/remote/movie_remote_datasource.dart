import 'package:dio/dio.dart';
import '../../models/movie_model/movie_model.dart';
import 'base_remote_datasource.dart';

class MovieRemoteDataSource extends BaseRemoteDataSource {
  final Dio dio;

  MovieRemoteDataSource(this.dio);

  Future<List<MovieModel>> getPopularMovies() async {
    return safeCall(() async {
      final response = await dio.get('/movie/popular');
      final List results = response.data['results'];
      return results.map((e) => MovieModel.fromJson(e)).toList();
    });
  }

  Future<List<MovieModel>> getTrendingMovies() async {
    return safeCall(() async {
      final res = await dio.get('/trending/movie/day');
      return (res.data['results'] as List)
          .map((e) => MovieModel.fromJson(e))
          .toList();
    });
  }

  Future<List<MovieModel>> getTopRatedMovies() async {
    return safeCall(() async {
      final res = await dio.get('/movie/top_rated');
      return (res.data['results'] as List)
          .map((e) => MovieModel.fromJson(e))
          .toList();
    });
  }

  Future<List<MovieModel>> searchMovies(String query) async {
    return safeCall(() async {
      final res = await dio.get(
        '/search/movie',
        queryParameters: {
          'query': query,
        },
      );
      return (res.data['results'] as List)
          .map((e) => MovieModel.fromJson(e))
          .toList();
    });
  }

  Future<Map<String, dynamic>> getMovieDetail(int id) async {
    return safeCall(() async {
      final res = await dio.get('/movie/$id');
      return res.data as Map<String, dynamic>;
    });
  }
}