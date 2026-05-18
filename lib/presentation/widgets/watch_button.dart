import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:what_to_watch/domain/entities/media_info.dart';
import '../viewmodels/watchlist_viewmodel.dart';
import 'media_status_sheet.dart';

class WatchButton extends StatelessWidget {
  final MediaInfo item;

  const WatchButton({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<WatchlistViewModel>();
    final isAdded = vm.isInWatchlist(item.id);

    return IconButton(
      icon: Icon(
        isAdded ? Icons.check : Icons.add,
        color: isAdded ? Colors.green : Colors.white,
      ),
      onPressed: () => WatchStatusSheet.show(context, vm: vm, item: item),
    );
  }
}
