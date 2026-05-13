import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/search_filter_viewmodel.dart';

class SearchFilterBar extends StatelessWidget {
  const SearchFilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<SearchFilterViewModel>();

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            FilterChip(
              label: const Text('All'),
              selected: vm.mediaType == 'all',
              onSelected: (_) => vm.setMediaType('all'),
            ),
            FilterChip(
              label: const Text('Movies'),
              selected: vm.mediaType == 'movie',
              onSelected: (_) => vm.setMediaType('movie'),
            ),
            FilterChip(
              label: const Text('TV'),
              selected: vm.mediaType == 'tv',
              onSelected: (_) => vm.setMediaType('tv'),
            ),
          ],
        ),

        const SizedBox(height: 10),

        // 🎭 Genres (упрощённо)
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _genreChip(context, 'All'),
              _genreChip(context, 'Action'),
              _genreChip(context, 'Drama'),
              _genreChip(context, 'Comedy'),
              _genreChip(context, 'Anime'),
              _genreChip(context, 'Sci-Fi'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _genreChip(BuildContext context, String genre) {
    final vm = context.watch<SearchFilterViewModel>();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: ChoiceChip(
        label: Text(genre),
        selected: vm.genre == genre.toLowerCase(),
        onSelected: (_) {
          vm.setGenre(genre.toLowerCase());
        },
      ),
    );
  }
}