import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tv_catalog/models/brand.dart';
import 'package:tv_catalog/models/tvdetail.dart';

class TvDetailData {
  Future<List<Tvdetail>> fetchDetails() async {
    QuerySnapshot querySnapshot =
        await FirebaseFirestore.instance.collection('TvDetails').get();

    List<Tvdetail> details = querySnapshot.docs.map((document) {
      return Tvdetail(
        id: document['id'] as String,
        title: document['title'] as String,
        discount: document['discount'] as String,
        categories: document['categories'] as String,
        imageUrl: document['imageUrl'] as String,
        oldPrice: document['oldPrice'].toDouble() as double,
        newPrice: document['newPrice'].toDouble() as double,
        availableSizes:
            (document['availableSizes'] as List<dynamic>).map((dynamic size) {
          return size.toString();
        }).toList(),
        rating: document['rating'].toDouble() as double,
        launchYear: document['launchYear'].toInt() as int,
      );
    }).toList();
    return details;
  }
}

class BrandData {
  Future<List<Brand>> fetchDetails() async {
    QuerySnapshot querySnapshot =
        await FirebaseFirestore.instance.collection('BrandDetails').get();

    List<Brand> details = querySnapshot.docs.map((document) {
      return Brand(
          id: document['id'] as String,
          title: document['title'] as String,
          imageUrl: document['imageUrl'] as String,
          cost: document['cost'] as String,
          discount: document['discount'] as String);
    }).toList();
    //print(details.length);
    return details;
  }
}
