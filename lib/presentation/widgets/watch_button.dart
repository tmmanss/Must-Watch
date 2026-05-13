import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/watch_item.dart';
import '../viewmodels/watchlist_viewmodel.dart';

class WatchButton extends StatelessWidget {
  final WatchItem item;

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
      onPressed: () {
        vm.toggle(item);
      },
    );
  }
}