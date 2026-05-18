import 'base_viewmodel.dart';

enum ContentFilter { all, movies, tv }

class AppStateViewModel extends BaseViewModel {
  ContentFilter filter = ContentFilter.all;

  void setFilter(ContentFilter value) {
    filter = value;
    notifyListeners();
  }
}
