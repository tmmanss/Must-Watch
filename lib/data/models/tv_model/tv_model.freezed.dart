// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tv_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TvModel _$TvModelFromJson(Map<String, dynamic> json) {
  return _TvModel.fromJson(json);
}

/// @nodoc
mixin _$TvModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get overview => throw _privateConstructorUsedError;
  @JsonKey(name: 'poster_path')
  String? get posterPath => throw _privateConstructorUsedError;
  @JsonKey(name: 'first_air_date')
  String? get firstAirDate => throw _privateConstructorUsedError;

  /// Serializes this TvModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TvModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TvModelCopyWith<TvModel> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TvModelCopyWith<$Res> {
  factory $TvModelCopyWith(TvModel value, $Res Function(TvModel) then) =
      _$TvModelCopyWithImpl<$Res, TvModel>;
  @useResult
  $Res call({
    int id,
    String name,
    String? overview,
    @JsonKey(name: 'poster_path') String? posterPath,
    @JsonKey(name: 'first_air_date') String? firstAirDate,
  });
}

/// @nodoc
class _$TvModelCopyWithImpl<$Res, $Val extends TvModel>
    implements $TvModelCopyWith<$Res> {
  _$TvModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TvModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? overview = freezed,
    Object? posterPath = freezed,
    Object? firstAirDate = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            overview: freezed == overview
                ? _value.overview
                : overview // ignore: cast_nullable_to_non_nullable
                      as String?,
            posterPath: freezed == posterPath
                ? _value.posterPath
                : posterPath // ignore: cast_nullable_to_non_nullable
                      as String?,
            firstAirDate: freezed == firstAirDate
                ? _value.firstAirDate
                : firstAirDate // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TvModelImplCopyWith<$Res> implements $TvModelCopyWith<$Res> {
  factory _$$TvModelImplCopyWith(
    _$TvModelImpl value,
    $Res Function(_$TvModelImpl) then,
  ) = __$$TvModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String name,
    String? overview,
    @JsonKey(name: 'poster_path') String? posterPath,
    @JsonKey(name: 'first_air_date') String? firstAirDate,
  });
}

/// @nodoc
class __$$TvModelImplCopyWithImpl<$Res>
    extends _$TvModelCopyWithImpl<$Res, _$TvModelImpl>
    implements _$$TvModelImplCopyWith<$Res> {
  __$$TvModelImplCopyWithImpl(
    _$TvModelImpl _value,
    $Res Function(_$TvModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TvModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? overview = freezed,
    Object? posterPath = freezed,
    Object? firstAirDate = freezed,
  }) {
    return _then(
      _$TvModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        overview: freezed == overview
            ? _value.overview
            : overview // ignore: cast_nullable_to_non_nullable
                  as String?,
        posterPath: freezed == posterPath
            ? _value.posterPath
            : posterPath // ignore: cast_nullable_to_non_nullable
                  as String?,
        firstAirDate: freezed == firstAirDate
            ? _value.firstAirDate
            : firstAirDate // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TvModelImpl implements _TvModel {
  const _$TvModelImpl({
    required this.id,
    required this.name,
    this.overview,
    @JsonKey(name: 'poster_path') this.posterPath,
    @JsonKey(name: 'first_air_date') this.firstAirDate,
  });

  factory _$TvModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TvModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final String? overview;
  @override
  @JsonKey(name: 'poster_path')
  final String? posterPath;
  @override
  @JsonKey(name: 'first_air_date')
  final String? firstAirDate;

  @override
  String toString() {
    return 'TvModel(id: $id, name: $name, overview: $overview, posterPath: $posterPath, firstAirDate: $firstAirDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TvModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.overview, overview) ||
                other.overview == overview) &&
            (identical(other.posterPath, posterPath) ||
                other.posterPath == posterPath) &&
            (identical(other.firstAirDate, firstAirDate) ||
                other.firstAirDate == firstAirDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, overview, posterPath, firstAirDate);

  /// Create a copy of TvModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TvModelImplCopyWith<_$TvModelImpl> get copyWith =>
      __$$TvModelImplCopyWithImpl<_$TvModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TvModelImplToJson(this);
  }
}

abstract class _TvModel implements TvModel {
  const factory _TvModel({
    required final int id,
    required final String name,
    final String? overview,
    @JsonKey(name: 'poster_path') final String? posterPath,
    @JsonKey(name: 'first_air_date') final String? firstAirDate,
  }) = _$TvModelImpl;

  factory _TvModel.fromJson(Map<String, dynamic> json) = _$TvModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  String? get overview;
  @override
  @JsonKey(name: 'poster_path')
  String? get posterPath;
  @override
  @JsonKey(name: 'first_air_date')
  String? get firstAirDate;

  /// Create a copy of TvModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TvModelImplCopyWith<_$TvModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
