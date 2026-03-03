// ignore_for_file: unused_import
import 'package:bookshelf_assessment/core/errors/api_error.dart';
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
  Future<(List<BookModel>?, ApiError?)> getBooks() async {
    try {
      final response = await _dioHandler.makeRequest(
        endpoint: '/books',
        method: RequestMethod.get,
      );
      final books = (response as List<dynamic>)
          .map((json) => BookModel.fromJson(json as Map<String, dynamic>))
          .toList();
      return (books, null);
    } catch (e) {
      switch (e) {
        case DioHandlerException(type: DioHandlerExceptionType.connectionError):
          return (null, NetworkError('Connection error. Please check your internet connection.'));
        case DioHandlerException(type: DioHandlerExceptionType.receiveTimeout):
          return (null, NotFoundError(404));
        case DioHandlerException(type: DioHandlerExceptionType.badResponse):
          return (null, UnauthorizedError());
        default:
          return (null, UnknownError(e));
      }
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
    } catch (e) {
      return null;
    }
  }
}
