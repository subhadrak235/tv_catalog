import 'package:flutter/material.dart';

import 'package:tv_catalog/models/brand.dart';

class Brands extends InkResponse {
  const Brands({super.key, required this.brand, required this.onSelectBrand});
  final Brand brand;
  final void Function() onSelectBrand;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onSelectBrand,
      splashColor: Theme.of(context).primaryColor,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Container(
          width: double.infinity,
          height: double.infinity,
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
              border: Border.all(
                color: Colors.blueGrey, // Color of the border
                width: 2.0, // Width of the border
              ),
              borderRadius: BorderRadius.circular(8),
              gradient: LinearGradient(
                colors: [
                  brand.color.withOpacity(0.55),
                  brand.color.withOpacity(0.9),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )),
          child: Column(
            //mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: Text(brand.title,
                    style: const TextStyle(
                      color: Colors.pink,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    )),
              ),
              const SizedBox(
                height: 15,
              ),
              Container(
                height: 120,
                width: 200,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.black,
                    width: 0.90,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Image.network(
                  brand.imageUrl,
                  fit: BoxFit.fill,
                ),
              ),
              const SizedBox(
                height: 15,
              ),
              Center(
                child: Text(brand.cost,
                    style: const TextStyle(
                      color: Color.fromARGB(255, 1, 41, 74),
                      fontSize: 18,
                      fontWeight: FontWeight.normal,
                    )),
              ),
              const SizedBox(
                height: 15,
              ),
              Center(
                child: Text(brand.discount,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onBackground,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    )),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
