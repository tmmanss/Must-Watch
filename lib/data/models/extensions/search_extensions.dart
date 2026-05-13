
import '../search_model/search_model.dart';

extension SearchX on SearchModel {
  String get displayTitle => title ?? name ?? '';

  String get mediaLabel => mediaType == 'movie' ? 'Movie' : 'TV';

  String get yearText {
    if (mediaType == 'movie') {
      return releaseDate?.split('-').first ?? '';
    } else {
      final start = firstAirDate?.split('-').first ?? '';
      final end = lastAirDate != null
          ? lastAirDate!.split('-').first
          : 'Now';
      return '$start - $end';
    }
  }
}