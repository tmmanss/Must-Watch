import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/router/route_names.dart';
import '../../domain/entities/watch_item.dart';
import '../viewmodels/watchlist_viewmodel.dart';

class PosterCard extends StatelessWidget {
  final String? posterPath;
  final int id;
  final String title;
  final String mediaType;
  final String? year;

  const PosterCard({
    super.key,
    required this.posterPath,
    required this.id,
    required this.title,
    required this.mediaType,
    this.year,
  });

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<WatchlistViewModel>();

    final item = WatchItem(
      id: id,
      title: title,
      posterPath: posterPath,
      mediaType: mediaType,
      year: year,
    );

    final isAdded = vm.isInWatchlist(id);

    final imageUrl = 'https://image.tmdb.org/t/p/w500$posterPath';

    return GestureDetector(
      onTap: () {
        context.pushNamed(
          RouteNames.homeDetails,
          pathParameters: {
            'id': id.toString(),
            'mediaType': mediaType,
          },
        );
      },
      child: Container(
        width: 120,
        margin: const EdgeInsets.only(right: 10),
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                imageUrl,
                height: 180,
                width: 120,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(color: Colors.grey),
              ),
            ),

            Positioned(
              top: 5,
              right: 5,
              child: GestureDetector(
                onTap: () {
                  vm.toggle(item);
                },
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Icon(
                    isAdded ? Icons.check : Icons.add,
                    size: 18,
                    color: isAdded ? Colors.green : Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
