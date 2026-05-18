import 'package:what_to_watch/domain/entities/media_status.dart';
import '../../../domain/entities/media_info.dart';

class MediaInfoModel {
  final int id;
  final String title;
  final String? posterPath;
  final String mediaType;
  final String? year;
  final String statusKey;
  final int addedAtMs;
  final int updatedAtMs;

  const MediaInfoModel({
    required this.id,
    required this.title,
    required this.mediaType,
    this.posterPath,
    this.year,
    required this.statusKey,
    required this.addedAtMs,
    required this.updatedAtMs,
  });

  factory MediaInfoModel.fromHive(Map map) {
    return MediaInfoModel(
      id: map['id'] as int,
      title: map['title'] as String,
      mediaType: map['mediaType'] as String,
      posterPath: map['posterPath'] as String?,
      year: map['year'] as String?,
      statusKey: map['statusKey'] as String? ?? MediaStatus.mustWatch.key,
      addedAtMs: map['addedAtMs'] as int? ?? 0,
      updatedAtMs: map['updatedAtMs'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toHive() => {
    'id': id,
    'title': title,
    'mediaType': mediaType,
    'posterPath': posterPath,
    'year': year,
    'statusKey': statusKey,
    'addedAtMs': addedAtMs,
    'updatedAtMs': updatedAtMs,
  };


  factory MediaInfoModel.fromFirestore(Map<String, dynamic> map) {
    return MediaInfoModel(
      id: map['id'] as int,
      title: map['title'] as String,
      mediaType: map['mediaType'] as String,
      posterPath: map['posterPath'] as String?,
      year: map['year'] as String?,
      statusKey: map['statusKey'] as String? ?? MediaStatus.mustWatch.key,
      addedAtMs: map['addedAtMs'] as int? ?? 0,
      updatedAtMs: map['updatedAtMs'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toFirestore() => {
    'id': id,
    'title': title,
    'mediaType': mediaType,
    'posterPath': posterPath,
    'year': year,
    'statusKey': statusKey,
    'addedAtMs': addedAtMs,
    'updatedAtMs': updatedAtMs,
  };

  factory MediaInfoModel.fromEntity(MediaInfo item) {
    return MediaInfoModel(
      id: item.id,
      title: item.title,
      mediaType: item.mediaType,
      posterPath: item.posterPath,
      year: item.year,
      statusKey: item.status.key,
      addedAtMs: item.addedAt.millisecondsSinceEpoch,
      updatedAtMs: item.updatedAt.millisecondsSinceEpoch,
    );
  }

  MediaInfo toEntity() {
    return MediaInfo(
      id: id,
      title: title,
      mediaType: mediaType,
      posterPath: posterPath,
      year: year,
      status: MediaStatusExtension.fromKey(statusKey),
      addedAt: DateTime.fromMillisecondsSinceEpoch(addedAtMs),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(updatedAtMs),
    );
  }
}
