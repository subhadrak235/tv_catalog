import 'package:flutter/material.dart';

class Brand {
  const Brand(
      {required this.id,
      required this.title,
      this.color = Colors.blueGrey,
      required this.imageUrl,
      required this.cost,
      required this.discount});
  final String id;
  final String title;
  final Color color;
  final String imageUrl;
  final String cost;
  final String discount;

  @override
  String toString() {
    return 'Tvdetail(id: $id, title: $title, imageUrl: $imageUrl,cost: $cost, discount: $discount)';
  }
}
