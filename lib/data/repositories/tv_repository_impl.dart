import '../../domain/repositories/tv_repository.dart';
import '../datasources/remote/tv_remote_datasource.dart';
import '../models/tv_model/tv_model.dart';

class TvRepositoryImpl implements TvRepository {
  final TvRemoteDataSource remote;

  TvRepositoryImpl(this.remote);

  @override
  Future<List<TvModel>> getPopularTv() {
    return remote.getPopularTv();
  }

  @override
  Future<List<TvModel>> getTrendingTv() {
    return remote.getTrendingTv();
  }

  @override
  Future<List<TvModel>> getTopRatedTv() {
    return remote.getTopRatedTv();
  }
}