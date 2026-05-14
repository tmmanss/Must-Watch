import '../../domain/entities/media_detail.dart';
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

  @override
  Future<MediaDetail> getTvDetail(int id) async {
    final json = await remote.getTvDetail(id);
    final genres = (json['genres'] as List? ?? [])
        .map((g) => g['name'] as String)
        .toList();
    return MediaDetail(
      id: json['id'] as int,
      title: json['name'] as String? ?? '',
      mediaType: 'tv',
      overview: json['overview'] as String?,
      posterPath: json['poster_path'] as String?,
      backdropPath: json['backdrop_path'] as String?,
      releaseDate: json['first_air_date'] as String?,
      lastAirDate: json['last_air_date'] as String?,
      voteAverage: (json['vote_average'] as num?)?.toDouble(),
      voteCount: json['vote_count'] as int?,
      genres: genres,
      status: json['status'] as String?,
      numberOfSeasons: json['number_of_seasons'] as int?,
      numberOfEpisodes: json['number_of_episodes'] as int?,
    );
  }
}