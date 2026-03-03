import 'package:flutter_test/flutter_test.dart';
import 'package:bookshelf_assessment/features/books/data/models/book_model.dart';
import 'package:bookshelf_assessment/core/extensions/book_extensions.dart';

/// Unit tests for Task 6: Extension Methods
///
/// Run these tests to verify your implementation:
///   flutter test test/task6_extensions_test.dart
///
/// NOTE: Requires Task 1 (BookModel) to be implemented.
/// If you skipped Task 1, copy the fallback first:
///   cp lib/_fallback/book_model.dart lib/features/books/data/models/book_model.dart
void main() {
  final sampleBook = BookModel.fromJson({
    'id': 1,
    'title': 'Clean Code',
    'author_name': 'Robert C. Martin',
    'published_at': '2008-08-01',
    'rating': 4.5,
    'tags': ['programming'],
    'cover_image_url': null,
    'is_available': true,
    'borrow_count': 142,
  });

  final lowRatedBook = BookModel.fromJson({
    'id': 2,
    'title': 'Bad Book',
    'author_name': 'Unknown',
    'published_at': '2020-01-01',
    'rating': 2.5,
    'tags': [],
    'cover_image_url': null,
    'is_available': false,
    'borrow_count': 3,
  });

  group('BookModelExtensions', () {
    test('formattedRating returns "4.5 / 5.0"', () {
      expect(sampleBook.formattedRating, '4.5 / 5.0');
    });

    test('formattedRating for 3.0 returns "3.0 / 5.0"', () {
      final book = sampleBook.copyWith(rating: 3.0);
      expect(book.formattedRating, '3.0 / 5.0');
    });

    test('isHighlyRated is true for 4.5', () {
      expect(sampleBook.isHighlyRated, isTrue);
    });

    test('isHighlyRated is true for exactly 4.0', () {
      final book = sampleBook.copyWith(rating: 4.0);
      expect(book.isHighlyRated, isTrue);
    });

    test('isHighlyRated is false for 3.9', () {
      final book = sampleBook.copyWith(rating: 3.9);
      expect(book.isHighlyRated, isFalse);
    });

    test('publicationYear returns correct year', () {
      expect(sampleBook.publicationYear, 2008);
    });
  });

  group('BookListExtensions', () {
    final books = [sampleBook, lowRatedBook];

    test('availableBooks returns only available books', () {
      final available = books.availableBooks;
      expect(available.length, 1);
      expect(available.first.title, 'Clean Code');
    });

    test('availableBooks does not modify original list', () {
      final original = [sampleBook, lowRatedBook];
      original.availableBooks;
      expect(original.length, 2); // unchanged
    });

    test('sortedByRating returns highest first', () {
      final sorted = books.sortedByRating;
      expect(sorted.first.rating, greaterThan(sorted.last.rating));
    });

    test('sortedByRating does NOT mutate original list', () {
      final original = [lowRatedBook, sampleBook]; // low first
      final sorted = original.sortedByRating;
      // Original should still have lowRatedBook first
      expect(original.first.title, 'Bad Book');
      // Sorted should have sampleBook first
      expect(sorted.first.title, 'Clean Code');
    });

    test('findById returns correct book', () {
      final found = books.findById(1);
      expect(found, isNotNull);
      expect(found!.title, 'Clean Code');
    });

    test('findById returns null for non-existent id', () {
      final found = books.findById(999);
      expect(found, isNull);
    });
  });

  group('StringBookExtensions', () {
    test('valid ISBN-13 without hyphens', () {
      expect('9780132350884'.isValidIsbn13, isTrue);
    });

    test('valid ISBN-13 with hyphens', () {
      expect('978-0-13-235088-4'.isValidIsbn13, isTrue);
    });

    test('invalid: too few digits', () {
      expect('978013235'.isValidIsbn13, isFalse);
    });

    test('invalid: contains letters', () {
      expect('978-ABC-1234567'.isValidIsbn13, isFalse);
    });

    test('invalid: too many digits', () {
      expect('97801323508841'.isValidIsbn13, isFalse);
    });
  });
}
