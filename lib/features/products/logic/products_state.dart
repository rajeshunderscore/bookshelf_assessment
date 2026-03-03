import 'package:equatable/equatable.dart';

import '../data/models/product_model.dart';

/// Status enum for tracking the loading lifecycle.
///
/// **Candidates:** Your BooksState (Task 2) should use the same pattern.
enum ProductsStatus { initial, loading, loaded, error }

/// State class for the ProductsCubit.
///
/// Key patterns to notice:
/// - Extends Equatable for value-based equality (BlocBuilder needs this)
/// - Uses a status enum instead of separate state subclasses
/// - copyWith method for immutable state updates
/// - Default values in the constructor
class ProductsState extends Equatable {
  final ProductsStatus status;
  final List<ProductModel> products;
  final String? errorMessage;

  const ProductsState({
    this.status = ProductsStatus.initial,
    this.products = const [],
    this.errorMessage,
  });

  ProductsState copyWith({
    ProductsStatus? status,
    List<ProductModel>? products,
    String? errorMessage,
  }) {
    return ProductsState(
      status: status ?? this.status,
      products: products ?? this.products,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, products, errorMessage];
}
