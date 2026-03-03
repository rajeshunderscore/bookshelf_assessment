import 'package:flutter_test/flutter_test.dart';
import 'package:bookshelf_assessment/features/books/data/models/book_model.dart';

/// Unit tests for Task 1: BookModel
///
/// Run these tests to verify your implementation:
///   flutter test test/task1_model_test.dart
void main() {
  group('BookModel', () {
    final sampleJson = {
      'id': 1,
      'title': 'Clean Code',
      'author_name': 'Robert C. Martin',
      'published_at': '2008-08-01',
      'rating': 4.5,
      'tags': ['programming', 'best-practices'],
      'cover_image_url': null,
      'is_available': true,
      'borrow_count': 142,
    };

    test('fromJson parses all fields correctly', () {
      final book = BookModel.fromJson(sampleJson);

      expect(book.id, 1);
      expect(book.title, 'Clean Code');
      expect(book.authorName, 'Robert C. Martin');
      expect(book.publishedAt, DateTime(2008, 8, 1));
      expect(book.rating, 4.5);
      expect(book.tags, ['programming', 'best-practices']);
      expect(book.coverImageUrl, isNull);
      expect(book.isAvailable, true);
      expect(book.borrowCount, 142);
    });

    test('fromJson handles rating as int (e.g., 4 instead of 4.0)', () {
      final json = {...sampleJson, 'rating': 4};
      final book = BookModel.fromJson(json);
      expect(book.rating, 4.0);
      expect(book.rating, isA<double>());
    });

    test('fromJson handles non-null cover_image_url', () {
      final json = {
        ...sampleJson,
        'cover_image_url': 'https://example.com/cover.jpg',
      };
      final book = BookModel.fromJson(json);
      expect(book.coverImageUrl, 'https://example.com/cover.jpg');
    });

    test('toJson produces correct map', () {
      final book = BookModel.fromJson(sampleJson);
      final json = book.toJson();

      expect(json['id'], 1);
      expect(json['title'], 'Clean Code');
      expect(json['author_name'], 'Robert C. Martin');
      expect(json['rating'], 4.5);
      expect(json['tags'], ['programming', 'best-practices']);
      expect(json['cover_image_url'], isNull);
      expect(json['is_available'], true);
      expect(json['borrow_count'], 142);
    });

    test('copyWith creates a new instance with overridden fields', () {
      final book = BookModel.fromJson(sampleJson);
      final updated = book.copyWith(title: 'Clean Code 2nd Edition', rating: 4.8);

      expect(updated.title, 'Clean Code 2nd Edition');
      expect(updated.rating, 4.8);
      // Unchanged fields should remain the same
      expect(updated.id, book.id);
      expect(updated.authorName, book.authorName);
    });

    test('Equatable: two identical books are equal', () {
      final book1 = BookModel.fromJson(sampleJson);
      final book2 = BookModel.fromJson(sampleJson);
      expect(book1, equals(book2));
    });

    test('Equatable: different books are not equal', () {
      final book1 = BookModel.fromJson(sampleJson);
      final book2 = BookModel.fromJson({...sampleJson, 'id': 999});
      expect(book1, isNot(equals(book2)));
    });
  });
}
