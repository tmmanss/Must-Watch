import 'package:dio/dio.dart';
import '../../models/tv_model/tv_model.dart';
import 'base_remote_datasource.dart';

class TvRemoteDataSource extends BaseRemoteDataSource {
  final Dio dio;

  TvRemoteDataSource(this.dio);

  Future<List<TvModel>> getPopularTv() async {
    return safeCall(() async {
      final res = await dio.get('/tv/popular');
      return (res.data['results'] as List)
          .map((e) => TvModel.fromJson(e))
          .toList();
    });
  }

  Future<List<TvModel>> getTrendingTv() async {
    return safeCall(() async {
      final res = await dio.get('/trending/tv/day');
      return (res.data['results'] as List)
          .map((e) => TvModel.fromJson(e))
          .toList();
    });
  }

  Future<List<TvModel>> getTopRatedTv() async {
    return safeCall(() async {
      final res = await dio.get('/tv/top_rated');
      return (res.data['results'] as List)
          .map((e) => TvModel.fromJson(e))
          .toList();
    });
  }

  Future<Map<String, dynamic>> getTvDetail(int id) async {
    return safeCall(() async {
      final res = await dio.get('/tv/$id');
      return res.data as Map<String, dynamic>;
    });
  }
}
