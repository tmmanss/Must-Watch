import 'media_status.dart';

class MediaInfo {
  final int id;
  final String title;
  final String? posterPath;
  final String mediaType;
  final String? year;
  final MediaStatus status;
  final DateTime addedAt;
  final DateTime updatedAt;

  const MediaInfo({
    required this.id,
    required this.title,
    required this.mediaType,
    this.posterPath,
    this.year,
    this.status = MediaStatus.mustWatch,
    required this.addedAt,
    required this.updatedAt,
  });

  MediaInfo copyWith({MediaStatus? status, DateTime? updatedAt}) {
    return MediaInfo(
      id: id,
      title: title,
      mediaType: mediaType,
      posterPath: posterPath,
      year: year,
      status: status ?? this.status,
      addedAt: addedAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
