class MediaDetail {
  final int id;
  final String title;
  final String mediaType;
  final String? overview;
  final String? posterPath;
  final String? backdropPath;
  final String? releaseDate;
  final double? voteAverage;
  final int? voteCount;
  final List<String> genres;
  final String? status;
  // Movie-specific
  final int? runtime; // minutes
  // TV-specific
  final int? numberOfSeasons;
  final int? numberOfEpisodes;
  final String? lastAirDate;

  const MediaDetail({
    required this.id,
    required this.title,
    required this.mediaType,
    this.overview,
    this.posterPath,
    this.backdropPath,
    this.releaseDate,
    this.voteAverage,
    this.voteCount,
    this.genres = const [],
    this.status,
    this.runtime,
    this.numberOfSeasons,
    this.numberOfEpisodes,
    this.lastAirDate,
  });

  /// Convenience: year string extracted from the relevant date field
  String? get year {
    final date = releaseDate ?? lastAirDate;
    if (date == null || date.isEmpty) return null;
    return date.split('-').first;
  }

  /// Formatted vote average, e.g. "7.8"
  String get ratingText =>
      voteAverage != null ? voteAverage!.toStringAsFixed(1) : '—';

  /// Human-readable runtime for movies, e.g. "2h 15m"
  String? get runtimeText {
    if (runtime == null) return null;
    final h = runtime! ~/ 60;
    final m = runtime! % 60;
    if (h == 0) return '${m}m';
    if (m == 0) return '${h}h';
    return '${h}h ${m}m';
  }
}
