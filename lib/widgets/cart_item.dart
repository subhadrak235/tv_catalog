import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tv_catalog/models/tvdetail.dart';
import 'package:tv_catalog/providers/cart_provider.dart';

class CartItem extends ConsumerWidget {
  const CartItem({
    super.key,
    required this.tvdetail,
    required this.onSelectTv,
  });

  final Tvdetail tvdetail;
  final void Function(Tvdetail tvdetail) onSelectTv;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: Colors.blueGrey,
                width: 3,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Padding(
              padding: const EdgeInsets.all(5),
              child: Row(
                children: [
                  Expanded(
                      child: Container(
                    width: 250,
                    height: 200,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      image: DecorationImage(
                        image: NetworkImage(tvdetail.imageUrl),
                        fit: BoxFit.fill,
                      ),
                    ),
                  )),
                  const SizedBox(width: 2),
                  Expanded(
                    flex: 1,
                    child: Container(
                      height: 200,
                      width: 250,
                      decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 154, 155, 155),
                          borderRadius: BorderRadius.circular(5)),
                      padding: const EdgeInsets.symmetric(
                          vertical: 15, horizontal: 5),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            tvdetail.title,
                            maxLines: 3,
                            softWrap: true,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Color.fromARGB(255, 1, 86, 45),
                            ),
                          ),
                          const SizedBox(height: 8),
                          RatingBar.builder(
                            initialRating: tvdetail.rating,
                            ignoreGestures: true,
                            minRating: 0,
                            itemSize: 20,
                            allowHalfRating: true,
                            itemBuilder: (context, _) => const Icon(
                              Icons.star,
                              color: Colors.yellow,
                            ),
                            onRatingUpdate: (double rating) {},
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '₹ ${tvdetail.newPrice}',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                '₹${tvdetail.oldPrice}',
                                style: const TextStyle(
                                  decoration: TextDecoration.lineThrough,
                                  decorationColor: Colors.red,
                                  decorationThickness: 2,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.red,
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Text('10% off',
                                  style: TextStyle(
                                    color: Color.fromARGB(255, 2, 50, 88),
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  )),
                            ],
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            height: 30,
                            child: Row(
                              children: [
                                const Text(
                                  'Qty : ',
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(width: 5),
                                Container(
                                  height: 50,
                                  width: 25,
                                  decoration: BoxDecoration(
                                    color:
                                        const Color.fromARGB(255, 47, 77, 48),
                                    borderRadius: BorderRadius.circular(3),
                                  ),
                                  child: IconButton(
                                    onPressed: () {
                                      final wasRemoved = ref
                                          .read(cartProvider.notifier)
                                          .decreaseQuantity(tvdetail.id);
                                      if (wasRemoved) {
                                        ScaffoldMessenger.of(context)
                                            .clearSnackBars();
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                              content:
                                                  Text('Tv removed from Cart')),
                                        );
                                      }
                                    },
                                    icon: const Icon(
                                      Icons.remove,
                                      size: 12,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  height: 50,
                                  width: 50,
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(
                                        255, 221, 236, 221),
                                    borderRadius: BorderRadius.circular(3),
                                  ),
                                  child: Center(
                                    child: Text(
                                      '${tvdetail.quantity}',
                                      style: const TextStyle(
                                        fontSize: 15,
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Visibility(
                                  visible: tvdetail.quantity < 20,
                                  child: Container(
                                    height: 50,
                                    width: 25,
                                    decoration: BoxDecoration(
                                      color:
                                          const Color.fromARGB(255, 47, 77, 48),
                                      borderRadius: BorderRadius.circular(3),
                                    ),
                                    child: IconButton(
                                      icon: const Icon(Icons.add,
                                          size: 12, color: Colors.white),
                                      onPressed: () {
                                        ref
                                            .read(cartProvider.notifier)
                                            .increaseQuantity(tvdetail.id);
                                      },
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
