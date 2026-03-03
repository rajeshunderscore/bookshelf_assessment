import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../logic/products_cubit.dart';
import '../../logic/products_state.dart';
import '../widgets/product_card.dart';

/// Screen that displays a list of products using BlocBuilder.
///
/// **Candidates:** Use this as a REFERENCE for your BooksListScreen (Task 4).
///
/// Key patterns to notice:
/// - Uses BlocBuilder to rebuild UI when state changes
/// - Handles all four states: initial, loading, error, loaded
/// - Calls loadProducts() when state is initial
/// - Shows CircularProgressIndicator for loading
/// - Shows error message + retry button for error
/// - Uses ListView.builder (NOT ListView with children) for the list
class ProductsListScreen extends StatelessWidget {
  const ProductsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
      ),
      body: BlocBuilder<ProductsCubit, ProductsState>(
        builder: (context, state) {
          // Initial state — trigger the load
          if (state.status == ProductsStatus.initial) {
            context.read<ProductsCubit>().loadProducts();
            return const SizedBox.shrink();
          }

          // Loading state — show spinner
          if (state.status == ProductsStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          // Error state — show message + retry
          if (state.status == ProductsStatus.error) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(
                    state.errorMessage ?? 'Something went wrong',
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: () =>
                        context.read<ProductsCubit>().loadProducts(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          // Loaded state — show list
          return ListView.builder(
            itemCount: state.products.length,
            itemBuilder: (context, index) {
              return ProductCard(product: state.products[index]);
            },
          );
        },
      ),
    );
  }
}
