import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/repositories/products_repository.dart';
import 'products_state.dart';

/// Cubit for the Products feature.
///
/// **Candidates:** Use this as a REFERENCE for how Cubits are written.
/// Your BooksCubit (Task 2) should follow the same pattern.
///
/// Key patterns to notice:
/// - Repository is injected via constructor (not created inside the Cubit)
/// - Initial state is set via `super(const ProductsState())`
/// - emit loading BEFORE the async call
/// - emit loaded or error AFTER the async call
/// - Uses state.copyWith() — never creates a brand new state from scratch
class ProductsCubit extends Cubit<ProductsState> {
  final ProductsRepository _repository;

  ProductsCubit(this._repository) : super(const ProductsState());

  /// Loads all products from the repository.
  Future<void> loadProducts() async {
    emit(state.copyWith(status: ProductsStatus.loading));

    final products = await _repository.getProducts();

    if (products != null) {
      emit(state.copyWith(
        status: ProductsStatus.loaded,
        products: products,
      ));
    } else {
      emit(state.copyWith(
        status: ProductsStatus.error,
        errorMessage: 'Failed to load products',
      ));
    }
  }
}
