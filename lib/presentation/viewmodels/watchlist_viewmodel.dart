import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:what_to_watch/domain/entities/media_info.dart';
import 'package:what_to_watch/domain/entities/media_status.dart';
import '../../domain/repositories/watchlist_repository.dart';
import 'base_viewmodel.dart';

class WatchlistViewModel extends BaseViewModel {
  final WatchlistRepository _repository;
  final FirebaseAuth _auth;

  String? _lastUserId;
  StreamSubscription<User?>? _authSub;

  WatchlistViewModel({
    required WatchlistRepository repository,
    required FirebaseAuth auth,
  }) : _repository = repository,
       _auth = auth {
    _lastUserId = _auth.currentUser?.uid;

    _authSub = _auth.authStateChanges().listen(_onAuthStateChanged);
  }

  String? get _userId => _auth.currentUser?.uid;

  Future<void> _onAuthStateChanged(User? user) async {
    final newUserId = user?.uid;

    if (newUserId == _lastUserId) return;

    final previousId = _lastUserId;
    _lastUserId = newUserId;

    if (newUserId == null) {
      await _repository.clearLocal();
    } else {
      if (previousId != null) {
        await _repository.clearLocal();
      }
      await _repository.syncFromRemote(newUserId);
    }

    notifyListeners();
  }

  List<MediaInfo> get allItems => _repository.getAll();

  bool isInWatchlist(int id) => _repository.isInWatchlist(id);

  List<MediaInfo> itemsByStatus(MediaStatus status) =>
      _repository.getByStatus(status);

  MediaStatus? currentStatus(int id) {
    try {
      return _repository.getAll().firstWhere((e) => e.id == id).status;
    } catch (_) {
      return null;
    }
  }

  Future<void> addWithStatus(MediaInfo item, MediaStatus status) async {
    final now = DateTime.now();
    final itemWithStatus = MediaInfo(
      id: item.id,
      title: item.title,
      mediaType: item.mediaType,
      posterPath: item.posterPath,
      year: item.year,
      status: status,
      addedAt: now,
      updatedAt: now,
    );
    await _repository.add(itemWithStatus);
    await _syncIfLoggedIn();
    notifyListeners();
  }

  Future<void> updateStatus(int id, MediaStatus newStatus) async {
    await _repository.updateStatus(id, newStatus);
    await _syncIfLoggedIn();
    notifyListeners();
  }

  Future<void> removeItem(int id) async {
    final uid = _userId;
    if (uid != null) {
      await _repository.removeFromRemote(uid, id);
    }
    await _repository.remove(id);
    notifyListeners();
  }

  Future<void> syncFromRemote() async {
    if (_userId == null) return;
    await _repository.syncFromRemote(_userId!);
    notifyListeners();
  }

  Future<void> _syncIfLoggedIn() async {
    if (_userId == null) return;
    await _repository.syncToRemote(_userId!);
  }

  @override
  void dispose() {
    _authSub?.cancel();
    super.dispose();
  }
}
