import '../../domain/entities/media_detail.dart';
import '../../domain/repositories/movie_repository.dart';
import '../../domain/repositories/tv_repository.dart';
import 'base_viewmodel.dart';

class DetailsViewModel extends BaseViewModel {
  final MovieRepository movieRepository;
  final TvRepository tvRepository;

  DetailsViewModel({
    required this.movieRepository,
    required this.tvRepository,
  });

  MediaDetail? detail;

  Future<void> fetchDetail(int id, String mediaType) async {
    await execute(() async {
      if (mediaType == 'movie') {
        detail = await movieRepository.getMovieDetail(id);
      } else {
        detail = await tvRepository.getTvDetail(id);
      }
    });
  }
}
