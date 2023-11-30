import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tv_catalog/models/brand.dart';

import 'package:tv_catalog/models/tvdetail.dart';
import 'package:tv_catalog/providers/search_provider.dart';
import 'package:tv_catalog/screens/tv_details.dart';
import 'package:tv_catalog/widgets/tv_item.dart';

// ignore: must_be_immutable
class SearchScreen extends ConsumerWidget {
  SearchScreen({
    super.key,
    this.title,
    required this.tvdetails,
    required this.brands,
  });

  String? title;
  List<Tvdetail> tvdetails;
  List<Brand> brands;

  void selectTv(BuildContext context, Tvdetail tvdetail) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => Tvdetailscreen(
          tvdetail: tvdetail,
        ),
      ),
    );
  }

  // String getBrandId(List<Brand> brands) {
  //   Iterable<Brand> sameBrand =
  //       brands.where((element) => element.title == title);
  //   String brandId = sameBrand.first.id;
  //   return brandId;
  // }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    List<Tvdetail> searchResults = ref.watch(searchProvider);
    final bool isSearching = searchResults.isNotEmpty;
    Widget content = const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
      ),
    );
    if (tvdetails.isNotEmpty) {
      content = Column(children: [
        const SizedBox(
          height: 5,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: TextField(
            decoration: const InputDecoration(
                labelText: 'Search', suffixIcon: Icon(Icons.search)),
            onChanged: (value) {
              ref
                  .read(searchProvider.notifier)
                  .performSearchQuery(value, tvdetails);
              //print(tvdetails);
              // print(getBrandId(brands));
            },
          ),
        ),
        Expanded(
          child: ListView.builder(
            controller: ScrollController(),
            itemCount: isSearching ? searchResults.length : tvdetails.length,
            itemBuilder: (ctx, index) => TvItem(
              tvdetail: isSearching ? searchResults[index] : tvdetails[index],
              onSelectTv: (tv) {
                selectTv(context, tv);
              },
            ),
          ),
        ),
      ]);
    } else {
      content = const Center(
          child: Text(
        'Oh No..! No item is added to Favorites',
        style: TextStyle(
            fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blueGrey),
      ));
    }
    title = isSearching ? 'Your Search Results' : title;
    if (title == null) {
      return content;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(title!),
      ),
      body: content,
    );
  }
}
