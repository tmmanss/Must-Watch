enum MediaStatus { mustWatch, upNext, inProgress, watched }

extension MediaStatusExtension on MediaStatus {
  String get label {
    switch (this) {
      case MediaStatus.mustWatch:
        return 'Must Watch';
      case MediaStatus.upNext:
        return 'Up Next';
      case MediaStatus.inProgress:
        return 'In Progress';
      case MediaStatus.watched:
        return 'Watched';
    }
  }

  String get key {
    return name;
  }

  static MediaStatus fromKey(String key) {
    return MediaStatus.values.firstWhere(
      (s) => s.name == key,
      orElse: () => MediaStatus.mustWatch,
    );
  }
}
