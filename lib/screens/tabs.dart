import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tv_catalog/models/brand.dart';
import 'package:tv_catalog/models/tvdetail.dart';
import 'package:tv_catalog/providers/cart_provider.dart';
import 'package:tv_catalog/providers/favorites_provider.dart';
import 'package:tv_catalog/providers/tvdetail_provider.dart';
import 'package:tv_catalog/screens/brand_screen.dart';
import 'package:tv_catalog/screens/cart_screen.dart';
//import 'package:tv_catalog/screens/search_screen.dart';
import 'package:tv_catalog/screens/tv_screen.dart';
//import 'package:tv_catalog/screens/tv_screen.dart';

class TabsScreen extends ConsumerStatefulWidget {
  const TabsScreen({super.key});

  @override
  ConsumerState<TabsScreen> createState() {
    return _TabsScreenState();
  }
}

class _TabsScreenState extends ConsumerState<TabsScreen> {
  int _selectedPageIndex = 0;

  void _selectPage(int index) {
    setState(() {
      _selectedPageIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final AsyncValue<List<Tvdetail>> availableTv = ref.watch(tvdetailProvider);
    final List<Tvdetail> tvList = availableTv.value ?? [];
    final AsyncValue<List<Brand>> availableBrands =
        ref.watch(branddetailProvider);
    final List<Brand> brandList = availableBrands.value ?? [];
    final favoriteTv = ref.watch(favoriteTvProvider);
    final cartTv = ref.watch(cartProvider);

    Widget activePage = BrandScreen(
      tvdetails: tvList,
      brands: brandList,
    );
    var activePageTitle = 'Tv Catalog';

    if (_selectedPageIndex == 1) {
      activePage = TvScreen(
        tvdetails: favoriteTv,
        brands: brandList,
      );
      activePageTitle = 'Your Favorites';
    }
    if (_selectedPageIndex == 2) {
      activePage = CartScreen(
        tvdetails: cartTv,
      );
      activePageTitle = 'Your Cart';
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(activePageTitle),
      ),
      body: activePage,
      bottomNavigationBar: BottomNavigationBar(
        onTap: _selectPage,
        currentIndex: _selectedPageIndex,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.tv),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag),
            label: 'Cart',
          ),
        ],
      ),
      persistentFooterButtons: _selectedPageIndex == 2 && cartTv.isNotEmpty
          ? [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      double price =
                          ref.read(cartProvider.notifier).proceedToBuy(cartTv);
                      showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                                title: Text(
                                  'Total Price: $price',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15),
                                ),
                                actions: [
                                  ElevatedButton(
                                      onPressed: Navigator.of(context).pop,
                                      child:
                                          const Center(child: Text('Buy Now')))
                                ],
                              ));
                    },
                    child: const Text('Proceed to buy'),
                  ),
                ],
              ),
            ]
          : null,
    );
  }
}
