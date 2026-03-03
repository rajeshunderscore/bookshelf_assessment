import 'package:flutter_test/flutter_test.dart';
import 'package:bookshelf_assessment/core/network/dio_handler.dart';
import 'package:bookshelf_assessment/features/books/data/repositories/books_repository.dart';

/// Unit tests for Task 3: BooksRepository.searchBooks
///
/// Run these tests to verify your implementation:
///   flutter test test/task3_repository_test.dart
///
/// NOTE: Requires Task 1 (BookModel) to be implemented.
/// If you skipped Task 1, copy the fallback first:
///   cp lib/_fallback/book_model.dart lib/features/books/data/models/book_model.dart
void main() {
  late BooksRepository repository;

  setUp(() {
    repository = BooksRepository(DioHandler());
  });

  group('BooksRepository', () {
    test('getBooks returns a list of books', () async {
      final books = await repository.getBooks();
      expect(books, isNotNull);
      expect(books!.length, greaterThan(0));
      expect(books.first.title, isNotEmpty);
    });

    test('searchBooks returns filtered results for "clean"', () async {
      final books = await repository.searchBooks('clean');
      expect(books, isNotNull);
      expect(books!.length, greaterThan(0));
      // "Clean Code" should be in results
      expect(
        books.any((b) => b.title.toLowerCase().contains('clean')),
        isTrue,
      );
    });

    test('searchBooks returns filtered results for "flutter"', () async {
      final books = await repository.searchBooks('flutter');
      expect(books, isNotNull);
      expect(books!.length, greaterThan(0));
      expect(
        books.any((b) => b.title.toLowerCase().contains('flutter')),
        isTrue,
      );
    });

    test('searchBooks returns empty list for no matches', () async {
      final books = await repository.searchBooks('xyznonexistent');
      expect(books, isNotNull);
      expect(books!, isEmpty);
    });

    test('searchBooks with empty query returns all books', () async {
      final allBooks = await repository.getBooks();
      final searchResults = await repository.searchBooks('');
      expect(searchResults, isNotNull);
      expect(searchResults!.length, allBooks!.length);
    });
  });
}
