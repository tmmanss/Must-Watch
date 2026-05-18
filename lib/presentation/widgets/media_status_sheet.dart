import 'package:flutter/material.dart';
import 'package:what_to_watch/domain/entities/media_info.dart';
import 'package:what_to_watch/domain/entities/media_status.dart';
import '../viewmodels/watchlist_viewmodel.dart';

class WatchStatusSheet {
  WatchStatusSheet._();

  static void show(
    BuildContext context, {
    required WatchlistViewModel vm,
    required MediaInfo item,
  }) {
    final isAdded = vm.isInWatchlist(item.id);

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) =>
          _WatchStatusSheetContent(vm: vm, item: item, isAdded: isAdded),
    );
  }
}

class _WatchStatusSheetContent extends StatelessWidget {
  final WatchlistViewModel vm;
  final MediaInfo item;
  final bool isAdded;

  const _WatchStatusSheetContent({
    required this.vm,
    required this.item,
    required this.isAdded,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Colors.grey[400],
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Text(
                item.title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            const Divider(),

            ...MediaStatus.values.map(
              (status) => _StatusTile(
                status: status,
                isActive: isAdded && vm.currentStatus(item.id) == status,
                onTap: () {
                  Navigator.pop(context);
                  if (isAdded && vm.currentStatus(item.id) == status) {
                    // повторный тап на активный статус — убираем
                    vm.removeItem(item.id);
                  } else if (isAdded) {
                    vm.updateStatus(item.id, status);
                  } else {
                    vm.addWithStatus(item, status);
                  }
                },
              ),
            ),

            if (isAdded) ...[
              const Divider(),
              ListTile(
                leading: const Icon(Icons.delete_outline, color: Colors.red),
                title: const Text(
                  'Remove from list',
                  style: TextStyle(color: Colors.red),
                ),
                onTap: () {
                  Navigator.pop(context);
                  vm.removeItem(item.id);
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StatusTile extends StatelessWidget {
  final MediaStatus status;
  final bool isActive;
  final VoidCallback onTap;

  const _StatusTile({
    required this.status,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        _iconFor(status),
        color: isActive ? Theme.of(context).colorScheme.primary : null,
      ),
      title: Text(status.label),
      trailing: isActive
          ? Icon(Icons.check, color: Theme.of(context).colorScheme.primary)
          : null,
      onTap: onTap,
    );
  }

  IconData _iconFor(MediaStatus status) {
    switch (status) {
      case MediaStatus.mustWatch:
        return Icons.bookmark_outline;
      case MediaStatus.upNext:
        return Icons.queue_play_next;
      case MediaStatus.inProgress:
        return Icons.play_circle_outline;
      case MediaStatus.watched:
        return Icons.check_circle_outline;
    }
  }
}
