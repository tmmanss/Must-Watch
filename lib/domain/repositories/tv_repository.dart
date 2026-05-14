import '../../data/models/tv_model/tv_model.dart';
import '../entities/media_detail.dart';

abstract class TvRepository {
  Future<List<TvModel>> getPopularTv();
  Future<List<TvModel>> getTrendingTv();
  Future<List<TvModel>> getTopRatedTv();
  Future<MediaDetail> getTvDetail(int id);
}