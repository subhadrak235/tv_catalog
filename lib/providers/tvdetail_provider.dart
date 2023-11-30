import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tv_catalog/data/required_data.dart';
import 'package:tv_catalog/models/brand.dart';
import 'package:tv_catalog/models/tvdetail.dart';

final tvdetailProvider = FutureProvider<List<Tvdetail>>((ref) async {
  return TvDetailData().fetchDetails();
});

final branddetailProvider = FutureProvider<List<Brand>>((ref) async {
  return BrandData().fetchDetails();
});
