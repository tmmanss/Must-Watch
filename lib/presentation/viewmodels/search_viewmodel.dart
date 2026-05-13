import 'dart:async';
import 'package:flutter/material.dart';
import 'package:what_to_watch/domain/repositories/search_repository.dart';
import '../../data/models/search_model/search_model.dart';
import '../../domain/entities/genre_map.dart';
import 'base_viewmodel.dart';

class SearchViewModel extends BaseViewModel {
  final SearchRepository repository;

  SearchViewModel(this.repository);

  final _controller = StreamController<List<SearchModel>>.broadcast();
  Stream<List<SearchModel>> get stream => _controller.stream;

  Future<void> search(String query) async {
    if (query.isEmpty) {
      _controller.add([]);
      return;
    }

    try {
      await execute(() async {
        final results = await repository.searchMulti(query);
        _controller.add(results);
      });
    } catch (e) {
      _controller.addError('Error loading data');
    }
  }

  List<SearchModel> applyFilter(
      List<SearchModel> items,
      String mediaType,
      String genre,
      ) {
    return items.where((item) {
      final typeMatch = mediaType == 'all' || item.mediaType == mediaType;
      final genreMatch = _matchGenre(item, genre);
      return typeMatch && genreMatch;
    }).toList();
  }

  bool _matchGenre(SearchModel item, String selectedGenre) {
    if (selectedGenre == 'all') return true;

    final ids = item.genreIds ?? [];

    for (final id in ids) {
      final name = GenreMap.movieGenres[id] ?? GenreMap.tvGenres[id];

      if (name?.toLowerCase() == selectedGenre.toLowerCase()) {
        return true;
      }
    }
    return false;
  }

  @override
  void dispose() {
    _controller.close();
    super.dispose();
  }
}