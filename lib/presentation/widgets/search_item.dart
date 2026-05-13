import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/models/search_model/search_model.dart';
import '../../domain/entities/watch_item.dart';
import '../viewmodels/watchlist_viewmodel.dart';
import '../../data/models/extensions/search_extensions.dart';

class SearchItem extends StatelessWidget {
  final SearchModel item;

  const SearchItem({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<WatchlistViewModel>();

    // 👉 API → WatchItem (переводим модель)
    final watchItem = WatchItem(
      id: item.id,
      title: item.displayTitle,
      posterPath: item.posterPath,
      mediaType: item.mediaType,
      year: item.yearText,
    );

    final imageUrl =
        'https://image.tmdb.org/t/p/w200${item.posterPath}';

    final isAdded = vm.isInWatchlist(item.id);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          // 🖼 Poster
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              imageUrl,
              width: 60,
              height: 90,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  Container(width: 60, height: 90, color: Colors.grey),
            ),
          ),

          const SizedBox(width: 12),

          // 📄 Info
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

          // ❤️ Watchlist button
          IconButton(
            icon: Icon(
              isAdded ? Icons.check : Icons.add,
              color: isAdded ? Colors.green : null,
            ),
            onPressed: () {
              vm.toggle(watchItem);
            },
          ),
        ],
      ),
    );
  }
}