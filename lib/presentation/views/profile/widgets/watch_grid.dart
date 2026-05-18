import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:what_to_watch/domain/entities/media_status.dart';
import '../../../../core/router/route_names.dart';
import '../../../viewmodels/watchlist_viewmodel.dart';
import '../../../widgets/media_status_sheet.dart';

class WatchGrid extends StatelessWidget {
  const WatchGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<WatchlistViewModel>();

    final items =
        vm.allItems.where((e) => e.status != MediaStatus.watched).toList()
          ..sort((a, b) {
            const order = {
              MediaStatus.inProgress: 0,
              MediaStatus.upNext: 1,
              MediaStatus.mustWatch: 2,
            };
            return (order[a.status] ?? 3).compareTo(order[b.status] ?? 3);
          });

    if (items.isEmpty) {
      return const Center(child: Text('Empty'));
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
        return _PosterCell(item: item, vm: vm);
      },
    );
  }
}

class _PosterCell extends StatelessWidget {
  final item;
  final WatchlistViewModel vm;

  const _PosterCell({required this.item, required this.vm});

  ({Color color, IconData icon})? _statusDecor(MediaStatus status) {
    switch (status) {
      case MediaStatus.inProgress:
        return (color: const Color(0xFF4FC3F7), icon: Icons.play_arrow_rounded);
      case MediaStatus.upNext:
        return (color: const Color(0xFFFFB74D), icon: Icons.queue_play_next);
      case MediaStatus.mustWatch:
        return null;
      case MediaStatus.watched:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final decor = _statusDecor(item.status);

    return GestureDetector(
      onTap: () => context.pushNamed(
        RouteNames.profileDetails,
        pathParameters: {'id': item.id.toString(), 'mediaType': item.mediaType},
      ),
      onLongPress: () => WatchStatusSheet.show(context, vm: vm, item: item),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            'https://image.tmdb.org/t/p/w200${item.posterPath}',
            fit: BoxFit.cover,
          ),

          if (decor != null)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(height: 3, color: decor.color),
            ),

          if (decor != null)
            Positioned(
              top: 4,
              right: 4,
              child: Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                  color: decor.color,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Icon(decor.icon, size: 12, color: Colors.black87),
              ),
            ),
        ],
      ),
    );
  }
}
