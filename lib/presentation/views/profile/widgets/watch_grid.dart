import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../../core/router/route_names.dart';
import '../../../viewmodels/watchlist_viewmodel.dart';

class WatchGrid extends StatelessWidget {
  const WatchGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<WatchlistViewModel>();

    final items = vm.items;

    if (items.isEmpty) {
      return const Center(child: Text("Empty"));
    }

    return GridView.builder(
      padding: const EdgeInsets.all(4),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 4,
        mainAxisSpacing: 4,
        childAspectRatio: 0.65,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];

        return GestureDetector(
          onTap: () {
            context.pushNamed(
              RouteNames.profileDetails,
              pathParameters: {
                'id': item.id.toString(),
                'mediaType': item.mediaType,
              },
            );
          },
          onLongPress: () {
            vm.toggle(item); // remove
          },
          child: Image.network(
            'https://image.tmdb.org/t/p/w200${item.posterPath}',
            fit: BoxFit.cover,
          ),
        );
      },
    );
  }
}