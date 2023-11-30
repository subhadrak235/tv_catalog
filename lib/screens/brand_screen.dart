import 'package:flutter/material.dart';

import 'package:tv_catalog/models/brand.dart';
import 'package:tv_catalog/models/tvdetail.dart';
import 'package:tv_catalog/screens/search_screen.dart';
import 'package:tv_catalog/widgets/brands.dart';

class BrandScreen extends StatelessWidget {
  const BrandScreen({super.key, required this.tvdetails, required this.brands});
  final List<Tvdetail> tvdetails;
  final List<Brand> brands;

  void tvDetail(BuildContext context, Brand brand) {
    final filtereddetails = tvdetails
        .where((detail) => detail.categories.contains(brand.id))
        .toList();
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => SearchScreen(
          title: brand.title,
          tvdetails: filtereddetails,
          brands: brands,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: GridView(
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.55,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      children: [
        for (final brand in brands)
          Brands(
            brand: brand,
            onSelectBrand: () {
              tvDetail(context, brand);
            },
          )
      ],
    ));
  }
}
