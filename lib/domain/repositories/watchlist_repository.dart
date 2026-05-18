import 'package:what_to_watch/domain/entities/media_info.dart';
import 'package:what_to_watch/domain/entities/media_status.dart';

abstract class WatchlistRepository {
  List<MediaInfo> getAll();

  List<MediaInfo> getByStatus(MediaStatus status);

  bool isInWatchlist(int id);

  Future<void> add(MediaInfo item);

  Future<void> remove(int id);

  Future<void> removeFromRemote(String userId, int id);

  Future<void> updateStatus(int id, MediaStatus newStatus);

  Future<void> syncFromRemote(String userId);

  Future<void> syncToRemote(String userId);

  Future<void> clearLocal();
}
