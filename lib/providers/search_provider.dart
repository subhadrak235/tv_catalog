import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tv_catalog/models/tvdetail.dart';

class SearchProvider extends StateNotifier<List<Tvdetail>> {
  SearchProvider() : super([]);
  void search(List<Tvdetail> tvdetails) {
    state = tvdetails;
  }

  void performSearchQuery(String inputValue, List<Tvdetail> tvdetails) {
    List<Tvdetail> searchResults = tvdetails
        .where((element) =>
            element.title.toLowerCase().contains(inputValue.toLowerCase()))
        .toList();
    print('results-------------------------> $searchResults');
    search(searchResults);
  }
}

final searchProvider =
    StateNotifierProvider<SearchProvider, List<Tvdetail>>((ref) {
  return SearchProvider();
});
