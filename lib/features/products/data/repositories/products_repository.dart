import '../../../../core/network/dio_handler.dart';
import '../models/product_model.dart';

/// Repository for the Products feature.
///
/// **Candidates:** Use this as a REFERENCE for how repositories are written.
/// Your BooksRepository (Task 3) should follow the same pattern.
class ProductsRepository {
  final DioHandler _dioHandler;

  ProductsRepository(this._dioHandler);

  /// Fetches all products from the API.
  ///
  /// Returns a list of [ProductModel] on success, or `null` on failure.
  /// This is the standard pattern: try/catch, parse response, return null on error.
  Future<List<ProductModel>?> getProducts() async {
    try {
      final response = await _dioHandler.makeRequest(
        endpoint: '/products',
        method: RequestMethod.get,
      );
      if (response == null) return null;
      return (response as List<dynamic>)
          .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return null;
    }
  }
}
