import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tv_catalog/models/tvdetail.dart';
import 'package:tv_catalog/providers/cart_provider.dart';
import 'package:tv_catalog/providers/favorites_provider.dart';
//import 'package:tv_catalog/screens/tabs.dart';

class Tvdetailscreen extends ConsumerStatefulWidget {
  @override
  const Tvdetailscreen({
    super.key,
    required this.tvdetail,
  });
  final Tvdetail tvdetail;

  @override
  ConsumerState<Tvdetailscreen> createState() {
    return _Tvdetailsscreen();
  }
}

class _Tvdetailsscreen extends ConsumerState<Tvdetailscreen> {
  @override
  Widget build(BuildContext context) {
    final favoriteTv = ref.watch(favoriteTvProvider);
    final cartTv = ref.watch(cartProvider);
    final isFavorite = favoriteTv.contains(widget.tvdetail);
    final isAddedtoCart = cartTv.contains(widget.tvdetail);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.tvdetail.title,
          style: const TextStyle(fontSize: 18),
        ),
        actions: [
          IconButton(
            onPressed: () {
              final wasAdded = ref
                  .read(favoriteTvProvider.notifier)
                  .toggleTvFavoriteStatus(widget.tvdetail);
              ScaffoldMessenger.of(context).clearSnackBars();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(wasAdded
                      ? 'Tv added as a favorite'
                      : 'Tv removed from favorites'),
                ),
              );
            },
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border_outlined,
              color: const Color.fromARGB(255, 239, 243, 247),
              size: 30,
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color.fromARGB(255, 111, 99, 99),
                      width: 3,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Image.network(
                    widget.tvdetail.imageUrl,
                    height: 250,
                    width: double.infinity,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Text(
                    'Display Sizes:',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Wrap(
                    spacing: 10,
                    children: widget.tvdetail.availableSizes.map((size) {
                      return Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Colors.grey,
                            width: 2,
                          ),
                        ),
                        child: Text(
                          size,
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                widget.tvdetail.title,
                style: const TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              RatingBar.builder(
                initialRating: widget.tvdetail.rating,
                ignoreGestures: true,
                minRating: 0,
                itemSize: 30,
                allowHalfRating: true,
                itemBuilder: (context, _) => const Icon(
                  Icons.star,
                  color: Color.fromARGB(255, 40, 129, 43),
                ),
                onRatingUpdate: (double rating) {},
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Text(
                    '10% off',
                    style: TextStyle(
                      color: Color.fromARGB(255, 40, 129, 43),
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '₹ ${widget.tvdetail.oldPrice}',
                    style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.lineThrough),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '₹ ${widget.tvdetail.newPrice}',
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                'Available Offers :',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '• ${widget.tvdetail.discount}\n• 10% off on Bank of Baroda Credit Card Txns, up to ₹1,500 on orders of ₹5,000 and above\n• 10% off on Bank of Baroda Credit Card EMI Txns, up to ₹2,000 on orders of ₹5,000 and above',
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Highlights:',
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                  '• Resolution: ${widget.tvdetail.resolution}\n• Color: ${widget.tvdetail.color}\n• Contrast: ${widget.tvdetail.contrast}\n• Speaker Type: ${widget.tvdetail.speakerType}\n• Sound Output: ${widget.tvdetail.soundOutput}\n• Micro Dimming: ${widget.tvdetail.microDimming}'),
              const SizedBox(height: 8),
              const Row(
                children: [
                  Text(
                    'Buy Now and Pay Later with EMI',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(
                    width: 8,
                  ),
                  Text(
                    'Activate Now',
                    style: TextStyle(
                      color: Colors.blue,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index) {
          if (index == 0) {
            final addCart =
                ref.read(cartProvider.notifier).addToCart(widget.tvdetail);
            ScaffoldMessenger.of(context).clearSnackBars();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content:
                    Text(addCart ? 'Tv added to Cart' : 'Tv removed from Cart'),
              ),
            );
          }
          if (index == 1) {
            double price =
                ref.read(cartProvider.notifier).buyNow(widget.tvdetail);
            showDialog(
                context: context,
                builder: (context) => AlertDialog(
                      title: Text(
                        '${widget.tvdetail.title}\n\nTotal Price: $price',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 15),
                      ),
                      actions: [
                        ElevatedButton(
                            onPressed: Navigator.of(context).pop,
                            // () {
                            //   Navigator.of(context).push(MaterialPageRoute(
                            //     builder: (context) => const TabsScreen(),
                            //   ));
                            // },
                            child: const Center(child: Text('Proceed to Buy'))),
                      ],
                    ));
          }
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(
              isAddedtoCart
                  ? Icons.shopping_cart
                  : Icons.shopping_cart_outlined,
              color: const Color.fromARGB(255, 3, 55, 98),
              size: 33,
            ),
            label: 'Cart',
          ),
          const BottomNavigationBarItem(
            icon: Icon(
              Icons.shopping_basket,
              color: Color.fromARGB(255, 54, 54, 54),
              size: 30,
            ),
            label: 'Buy Now',
          ),
        ],
      ),
    );
  }
}
