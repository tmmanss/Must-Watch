import '../../data/models/tv_model/tv_model.dart';
import '../../domain/repositories/tv_repository.dart';
import 'base_viewmodel.dart';

class TvViewModel extends BaseViewModel {
  final TvRepository repository;

  TvViewModel(this.repository);

  List<TvModel> trending = [];
  List<TvModel> popular = [];
  List<TvModel> topRated = [];

  Future<void> fetchAll() async {
    await execute(() async {
      final results = await Future.wait([
        repository.getTrendingTv(),
        repository.getPopularTv(),
        repository.getTopRatedTv(),
      ]);

      trending = results[0];
      popular = results[1];
      topRated = results[2];
    });
  }
}
