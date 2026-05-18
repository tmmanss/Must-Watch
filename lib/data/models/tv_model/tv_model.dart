import 'package:freezed_annotation/freezed_annotation.dart';

part 'tv_model.freezed.dart';

part 'tv_model.g.dart';

@freezed
class TvModel with _$TvModel {
  const factory TvModel({
    required int id,
    required String name,
    String? overview,
    @JsonKey(name: 'poster_path') String? posterPath,
    @JsonKey(name: 'first_air_date') final String? firstAirDate,
  }) = _TvModel;

  factory TvModel.fromJson(Map<String, dynamic> json) =>
      _$TvModelFromJson(json);
}
