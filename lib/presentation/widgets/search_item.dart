import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:what_to_watch/domain/entities/media_info.dart';
import '../../data/models/extensions/search_extensions.dart';
import '../../data/models/search_model/search_model.dart';
import '../viewmodels/watchlist_viewmodel.dart';
import 'media_status_sheet.dart';

class SearchItem extends StatelessWidget {
  final SearchModel item;

  const SearchItem({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<WatchlistViewModel>();

    final watchItem = MediaInfo(
      id: item.id,
      title: item.displayTitle,
      posterPath: item.posterPath,
      mediaType: item.mediaType,
      year: item.yearText,
      addedAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    final isAdded = vm.isInWatchlist(item.id);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              'https://image.tmdb.org/t/p/w200${item.posterPath}',
              width: 60,
              height: 90,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  Container(width: 60, height: 90, color: Colors.grey),
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.displayTitle,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(item.mediaLabel),
                    const SizedBox(width: 6),
                    const Icon(Icons.circle, size: 4),
                    const SizedBox(width: 6),
                    Text(item.yearText),
                  ],
                ),
              ],
            ),
          ),

          IconButton(
            icon: Icon(
              isAdded ? Icons.check : Icons.add,
              color: isAdded ? Colors.green : null,
            ),
            onPressed: () =>
                WatchStatusSheet.show(context, vm: vm, item: watchItem),
          ),
        ],
      ),
    );
  }
}
