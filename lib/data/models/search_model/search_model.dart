import 'package:freezed_annotation/freezed_annotation.dart';

part 'search_model.freezed.dart';
part 'search_model.g.dart';

@freezed
class SearchModel with _$SearchModel {
  const factory SearchModel({
    required int id,

    String? title,        // movie
    String? name,         // tv

    @JsonKey(name: 'poster_path')
    String? posterPath,

    @JsonKey(name: 'media_type')
    required String mediaType, // movie / tv

    @JsonKey(name: 'release_date')
    String? releaseDate,

    @JsonKey(name: 'first_air_date')
    String? firstAirDate,

    @JsonKey(name: 'last_air_date')
    String? lastAirDate,

    @JsonKey(name: 'genre_ids')
    final List<int>? genreIds,
  }) = _SearchModel;

  factory SearchModel.fromJson(Map<String, dynamic> json) =>
      _$SearchModelFromJson(json);
}

