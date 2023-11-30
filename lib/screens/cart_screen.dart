import 'package:flutter/material.dart';

import 'package:tv_catalog/models/tvdetail.dart';
import 'package:tv_catalog/screens/tv_details.dart';
import 'package:tv_catalog/widgets/cart_item.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({
    super.key,
    this.title,
    required this.tvdetails,
  });

  final String? title;
  final List<Tvdetail> tvdetails;
  void selectTv(BuildContext context, Tvdetail tvdetail) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => Tvdetailscreen(
          tvdetail: tvdetail,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget content = const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
      ),
    );

    if (tvdetails.isNotEmpty) {
      content = ListView.builder(
        controller: ScrollController(),
        itemCount: tvdetails.length,
        itemBuilder: (ctx, index) => CartItem(
          tvdetail: tvdetails[index],
          onSelectTv: (tv) {
            selectTv(context, tv);
          },
        ),
      );
    } else {
      content = const Center(
          child: Text(
        'Oh No..! No items are added to Cart',
        style: TextStyle(
            fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blueGrey),
      ));
    }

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
