import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:what_to_watch/domain/entities/media_info.dart';
import '../../core/router/route_names.dart';
import '../viewmodels/watchlist_viewmodel.dart';
import 'media_status_sheet.dart';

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

    final item = MediaInfo(
      id: id,
      title: title,
      posterPath: posterPath,
      mediaType: mediaType,
      year: year,
      addedAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    final isAdded = vm.isInWatchlist(id);

    return GestureDetector(
      onTap: () => context.pushNamed(
        RouteNames.homeDetails,
        pathParameters: {'id': id.toString(), 'mediaType': mediaType},
      ),
      child: Container(
        width: 120,
        margin: const EdgeInsets.only(right: 10),
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                'https://image.tmdb.org/t/p/w500$posterPath',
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
                onTap: () => WatchStatusSheet.show(context, vm: vm, item: item),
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
