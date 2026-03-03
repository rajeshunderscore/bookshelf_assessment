// ignore_for_file: unused_import
import '../../../../core/network/dio_handler.dart';
import '../models/book_model.dart';

// ╔══════════════════════════════════════════════════════════════════════╗
// ║  TASK 3: Repository Method Implementation (15 marks)                ║
// ║                                                                      ║
// ║  Implement the searchBooks method in BooksRepository below.          ║
// ║                                                                      ║
// ║  REFERENCE: See ProductsRepository in                                ║
// ║    lib/features/products/data/repositories/products_repository.dart  ║
// ╚══════════════════════════════════════════════════════════════════════╝

class BooksRepository {
  final DioHandler _dioHandler;

  BooksRepository(this._dioHandler);

  /// Fetches all books from the API.
  /// This method is ALREADY IMPLEMENTED — use it as a reference.
  Future<List<BookModel>?> getBooks() async {
    try {
      final response = await _dioHandler.makeRequest(
        endpoint: '/books',
        method: RequestMethod.get,
      );
      if (response == null) return null;
      return (response as List<dynamic>)
          .map((json) => BookModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return null;
    }
  }

  Future<List<BookModel>?> searchBooks(String query) async {
    try {
      final response = await _dioHandler.makeRequest(
        endpoint: '/books/search',
        method: RequestMethod.get,
        queryParameters: {'q': query},
      );
      if (response == null) return null;
      return (response as List<dynamic>)
          .map((json) => BookModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return null;
    }
  }


  // ─── YOUR CODE BELOW ───

  // TODO: Implement searchBooks(String query) method
  //
  // Requirements:
  // - Endpoint: GET /books/search
  // - Pass the query as a query parameter: {'q': query}
  // - Return type: Future<List<BookModel>?> (null on failure)
  // - Follow the EXACT same pattern as getBooks() above
  // - Use try/catch and return null on error
  //
  // Hint: Use the queryParameters parameter of makeRequest()
}





