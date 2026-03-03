// // ignore_for_file: unused_import
 import '../../../../core/network/dio_handler.dart';
 import '../models/book_model.dart';
 import '../../../../core/errors/api_error.dart';

// // ╔══════════════════════════════════════════════════════════════════════╗
// // ║  TASK 3: Repository Method Implementation (15 marks)                ║
// // ║                                                                      ║
// // ║  Implement the searchBooks method in BooksRepository below.          ║
// // ║                                                                      ║
// // ║  REFERENCE: See ProductsRepository in                                ║
// // ║    lib/features/products/data/repositories/products_repository.dart  ║
// // ╚══════════════════════════════════════════════════════════════════════╝

// class BooksRepository {
//   final DioHandler _dioHandler;

//   BooksRepository(this._dioHandler);

//   /// Fetches all books from the API.
//   /// This method is ALREADY IMPLEMENTED — use it as a reference.
//   Future<List<BookModel>?> getBooks() async {
//     try {
//       final response = await _dioHandler.makeRequest(
//         endpoint: '/books',
//         method: RequestMethod.get,
//       );
//       if (response == null) return null;
//       return (response as List<dynamic>)
//           .map((json) => BookModel.fromJson(json as Map<String, dynamic>))
//           .toList();
//     } catch (_) {
//       return null;
//     }
//   }
    


//   // ─── YOUR CODE BELOW ───

//   // TODO: Implement searchBooks(String query) method
//   //
//   // Requirements:
//   // - Endpoint: GET /books/search
//   // - Pass the query as a query parameter: {'q': query}
//   // - Return type: Future<List<BookModel>?> (null on failure)
//   // - Follow the EXACT same pattern as getBooks() above
//   // - Use try/catch and return null on error
//   //
//   // Hint: Use the queryParameters parameter of makeRequest()


//   Future<List<BookModel>?> searchBooks(String query) async {
//     try {
//       final response = await _dioHandler.makeRequest(
//         endpoint: '/books/search',
//         method: RequestMethod.get,
//         queryParameters: {'q': query},
//       );
//       if (response == null) return null;
//       return (response as List<dynamic>)
//           .map((json) => BookModel.fromJson(json as Map<String, dynamic>))
//           .toList();
//     } catch (_) {
//       return null;
//     }
// }

// }

 



 
/// Repository for the Books feature.
class BooksRepository {
  final DioHandler _dioHandler;

  BooksRepository(this._dioHandler);


  Future<(List<BookModel>?, ApiError?)> getBooksWithError() async {
    try {
      final response = await _dioHandler.makeRequest(
        endpoint: '/books',
        method: RequestMethod.get,
      );

      if (response == null) return (null, null);

      final books = (response as List<dynamic>)
          .map((json) => BookModel.fromJson(json as Map<String, dynamic>))
          .toList();

      return (books, null);
    } on DioHandlerException catch (e) {
      final dyn = e as dynamic;

      final type = (() {
        try {
          return dyn.type;
        } catch (_) {
          return null;
        }
      })();

      final statusCode = (() {
        try {
          return dyn.statusCode as int?;
        } catch (_) {
          return null;
        }
      })();

      final message = (() {
        try {
          return dyn.message as String?;
        } catch (_) {
          return null;
        }
      })();

      if (type == 'network' ||
          type == 'no_connection' ||
          (message != null && message.toLowerCase().contains('socket'))) {
        return (null, NetworkError(message ?? 'Network error'));
      }

      if (statusCode == 404) return (null, NotFoundError(404));
      if (statusCode == 401) return (null, UnauthorizedError());

      if (type == 'notFound' || type == '404') return (null, NotFoundError(statusCode ?? 404));
      if (type == 'unauthorized' || type == 'unauthenticated') return (null, UnauthorizedError());

      return (null, UnknownError(e));
    } catch (e) {
      return (null, UnknownError(e));
    }
  }

  
  Future<List<BookModel>?> getBooks() async {
    final (books, error) = await getBooksWithError();
    
    if (error != null) return null;
    return books;
  }

  /// Searches books by query.
  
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
}


