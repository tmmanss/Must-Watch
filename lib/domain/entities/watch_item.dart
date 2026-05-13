class WatchItem {
  final int id;
  final String title;
  final String? posterPath;
  final String mediaType;
  final String? year;

  WatchItem({
    required this.id,
    required this.title,
    required this.mediaType,
    this.posterPath,
    this.year,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'posterPath': posterPath,
    'mediaType': mediaType,
    'year': year,
  };

  factory WatchItem.fromJson(Map<String, dynamic> json) {
    return WatchItem(
      id: json['id'],
      title: json['title'],
      posterPath: json['posterPath'],
      mediaType: json['mediaType'],
      year: json['year'],
    );
  }
}