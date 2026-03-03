import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

/// A fully-implemented model class for the Products feature.
///
/// **Candidates:** Use this as a REFERENCE for how models are written
/// in this codebase. Your BookModel (Task 1) should follow the same pattern.
class ProductModel extends Equatable {
  final int id;
  final String name;
  final double price;
  final String category;
  final bool inStock;
  final int quantity;

  const ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.inStock,
    required this.quantity,
  });

  /// Deserialize from JSON map.
  /// Note: `price` comes as `num` from JSON, so we use `.toDouble()`.
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as int,
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
      category: json['category'] as String,
      inStock: json['in_stock'] as bool,
      quantity: json['quantity'] as int,
    );
  }

  /// Serialize to JSON map.
  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'price': price,
        'category': category,
        'in_stock': inStock,
        'quantity': quantity,
      };

  /// Creates a copy with optional field overrides.
  ProductModel copyWith({
    int? id,
    String? name,
    double? price,
    String? category,
    bool? inStock,
    int? quantity,
  }) {
    return ProductModel(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      category: category ?? this.category,
      inStock: inStock ?? this.inStock,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  List<Object?> get props => [id, name, price, category, inStock, quantity];
}
