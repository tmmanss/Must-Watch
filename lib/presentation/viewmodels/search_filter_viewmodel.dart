import 'base_viewmodel.dart';

class SearchFilterViewModel extends BaseViewModel {
  String mediaType = 'all';
  String genre = 'all';

  void setMediaType(String type) {
    mediaType = type;
    notifyListeners();
  }

  void setGenre(String value) {
    genre = value;
    notifyListeners();
  }

  void reset() {
    mediaType = 'all';
    genre = 'all';
    notifyListeners();
  }
}
