import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/models/search_model/search_model.dart';
import '../viewmodels/search_filter_viewmodel.dart';
import '../viewmodels/search_viewmodel.dart';
import '../widgets/search_filter_bar.dart';
import '../widgets/search_item.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<SearchViewModel>();
    final filter = context.watch<SearchFilterViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          onChanged: vm.search,
          decoration: const InputDecoration(
            hintText: 'Search movies & TV...',
            border: InputBorder.none,
          ),
        ),
      ),

      body: Column(
        children: [
          const SearchFilterBar(),

          Expanded(
            child: StreamBuilder<List<SearchModel>>(
              stream: vm.stream,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(child: Text(snapshot.error.toString()));
                }

                final items = snapshot.data ?? [];

                final filter = context.watch<SearchFilterViewModel>();
                final vm = context.watch<SearchViewModel>();

                final filtered = vm.applyFilter(
                  items,
                  filter.mediaType,
                  filter.genre,
                );

                if (filtered.isEmpty) {
                  return const Center(child: Text('No results'));
                }

                return ListView.builder(
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    return SearchItem(item: filtered[index]);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
