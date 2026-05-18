import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:what_to_watch/data/models/media_info_model/media_info_model.dart';
import 'package:what_to_watch/domain/entities/media_info.dart';
import 'package:what_to_watch/domain/entities/media_status.dart';

import '../../domain/repositories/watchlist_repository.dart';
import '../datasources/local/watchlist_local_datasource.dart';
import '../datasources/remote/watchlist_remote_datasource.dart';

class WatchlistRepositoryImpl implements WatchlistRepository {
  final WatchlistLocalDataSource _local;
  final WatchlistRemoteDataSource _remote;
  final Connectivity _connectivity;

  WatchlistRepositoryImpl({
    required WatchlistLocalDataSource local,
    required WatchlistRemoteDataSource remote,
    required Connectivity connectivity,
  }) : _local = local,
       _remote = remote,
       _connectivity = connectivity;

  Future<bool> get _isOnline async {
    final result = await _connectivity.checkConnectivity();
    return result != ConnectivityResult.none;
  }

  @override
  List<MediaInfo> getAll() => _local.getAll().map((m) => m.toEntity()).toList();

  @override
  List<MediaInfo> getByStatus(MediaStatus status) =>
      getAll().where((item) => item.status == status).toList();

  @override
  bool isInWatchlist(int id) => _local.getById(id) != null;

  @override
  Future<void> add(MediaInfo item) async {
    final model = MediaInfoModel.fromEntity(item);
    await _local.save(model);
    if (await _isOnline) {}
  }

  @override
  Future<void> remove(int id) async {
    await _local.delete(id);
  }

  @override
  Future<void> removeFromRemote(String userId, int id) async {
    if (!await _isOnline) return;
    await _remote.delete(userId, id);
  }

  @override
  Future<void> updateStatus(int id, MediaStatus newStatus) async {
    final existing = _local.getById(id);
    if (existing == null) return;

    final updated = existing.toEntity().copyWith(
      status: newStatus,
      updatedAt: DateTime.now(),
    );
    await _local.save(MediaInfoModel.fromEntity(updated));
  }

  @override
  Future<void> syncFromRemote(String userId) async {
    if (!await _isOnline) return;
    final remoteModels = await _remote.fetchAll(userId);
    final localMap = {for (final m in _local.getAll()) m.id: m};
    for (final remote in remoteModels) {
      final local = localMap[remote.id];
      if (local == null || remote.updatedAtMs > local.updatedAtMs) {
        await _local.save(remote);
      }
    }
  }

  @override
  Future<void> syncToRemote(String userId) async {
    if (!await _isOnline) return;
    final all = _local.getAll();
    for (final model in all) {
      await _remote.save(userId, model);
    }
  }

  @override
  Future<void> clearLocal() async {
    await _local.clearAll();
  }
}
