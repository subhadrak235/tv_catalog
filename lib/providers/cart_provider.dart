import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tv_catalog/models/tvdetail.dart';

class CartNotifier extends StateNotifier<List<Tvdetail>> {
  CartNotifier() : super([]);

  bool addToCart(Tvdetail tvdetail) {
    final tvAddtoCart = state.contains(tvdetail);

    if (tvAddtoCart) {
      state = state.where((m) => m.id != tvdetail.id).toList();
      return false;
    } else {
      state = [...state, tvdetail];
      Future.delayed(const Duration(minutes: 10), () {
        state = state.where((cartItem) => cartItem != tvdetail).toList();
      });
      return true;
    }
  }

  void removeFromCart(String detailId) {
    state = state.where((item) => item.id != detailId).toList();
  }

  void increaseQuantity(String detailId) {
    final index = state.indexWhere((item) => item.id == detailId);
    if (index != -1 && state[index].quantity < 20) {
      state[index].quantity++;
      state = List.from(state);
    }
  }

  bool decreaseQuantity(String detailId) {
    final index = state.indexWhere((item) => item.id == detailId);
    if (index != -1 && state[index].quantity > 1) {
      state[index].quantity--;
      state = List.from(state);
      return false;
    } else {
      state = state.where((m) => m.id != detailId).toList();
      return true;
    }
  }

  double buyNow(Tvdetail tvdetail) {
    double price;
    price = (tvdetail.quantity * (tvdetail.newPrice));
    return price;
  }

  double proceedToBuy(List<Tvdetail> tvdetails) {
    double price = 0;
    final priceList = tvdetails.map((e) => e.newPrice).toList();
    final quantityList = tvdetails.map((e) => e.quantity).toList();
    for (int i = 0; i < priceList.length; i++) {
      price = price + (priceList[i] * quantityList[i]);
    }
    return price;
  }
}

final cartProvider = StateNotifierProvider<CartNotifier, List<Tvdetail>>((ref) {
  return CartNotifier();
});
