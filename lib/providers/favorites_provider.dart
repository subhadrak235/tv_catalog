import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tv_catalog/models/tvdetail.dart';

class FavoriteTvNotifier extends StateNotifier<List<Tvdetail>> {
  FavoriteTvNotifier() : super([]);

  bool toggleTvFavoriteStatus(Tvdetail tvdetail) {
    final tvIsFavorite = state.contains(tvdetail);
    if (tvIsFavorite) {
      state = state.where((m) => m.id != tvdetail.id).toList();
      return false;
    } else {
      state = [...state, tvdetail];
      return true;
    }
  }
}

final favoriteTvProvider =
    StateNotifierProvider<FavoriteTvNotifier, List<Tvdetail>>((ref) {
  return FavoriteTvNotifier();
});
