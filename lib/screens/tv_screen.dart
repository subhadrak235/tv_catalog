import 'package:flutter/material.dart';
import 'package:tv_catalog/models/brand.dart';
import 'package:tv_catalog/models/tvdetail.dart';
import 'package:tv_catalog/screens/tv_details.dart';
import 'package:tv_catalog/widgets/tv_item.dart';

class TvScreen extends StatelessWidget {
  const TvScreen(
      {super.key, this.title, required this.tvdetails, required this.brands});

  final String? title;
  final List<Tvdetail> tvdetails;
  final List<Brand> brands;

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
      content = Column(
        children: [
          const SizedBox(
            height: 5,
          ),
          const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: TextField(
                decoration: InputDecoration(
                    labelText: 'Search', suffixIcon: Icon(Icons.search)),
              )),
          Expanded(
            child: ListView.builder(
              controller: ScrollController(),
              itemCount: tvdetails.length,
              itemBuilder: (ctx, index) => TvItem(
                tvdetail: tvdetails[index],
                onSelectTv: (tv) {
                  selectTv(context, tv);
                },
              ),
            ),
          ),
        ],
      );
    } else {
      content = const Center(
          child: Text(
        'Oh No..! No item is added to Favorites',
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
