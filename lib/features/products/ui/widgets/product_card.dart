import 'package:flutter/material.dart';

import '../../data/models/product_model.dart';

/// A card widget that displays a single product.
///
/// **Candidates:** A similar BookCard is provided for you (pre-built).
/// You don't need to build BookCard — just use it in your BooksListScreen.
class ProductCard extends StatelessWidget {
  final ProductModel product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor:
              product.inStock ? Colors.green.shade100 : Colors.red.shade100,
          child: Icon(
            product.inStock ? Icons.check : Icons.close,
            color: product.inStock ? Colors.green : Colors.red,
          ),
        ),
        title: Text(
          product.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(product.category),
        trailing: Text(
          '\$${product.price.toStringAsFixed(2)}',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.blueGrey,
          ),
        ),
      ),
    );
  }
}
