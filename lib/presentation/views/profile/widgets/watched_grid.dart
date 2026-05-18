import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:what_to_watch/domain/entities/media_status.dart';
import '../../../../core/router/route_names.dart';
import '../../../viewmodels/watchlist_viewmodel.dart';
import '../../../widgets/media_status_sheet.dart';

class WatchedGrid extends StatelessWidget {
  const WatchedGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<WatchlistViewModel>();
    final items = vm.itemsByStatus(MediaStatus.watched);

    if (items.isEmpty) {
      return const Center(child: Text('Nothing watched yet'));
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
          onTap: () => context.pushNamed(
            RouteNames.profileDetails,
            pathParameters: {
              'id': item.id.toString(),
              'mediaType': item.mediaType,
            },
          ),
          onLongPress: () => WatchStatusSheet.show(context, vm: vm, item: item),
          child: Image.network(
            'https://image.tmdb.org/t/p/w200${item.posterPath}',
            fit: BoxFit.cover,
          ),
        );
      },
    );
  }
}
