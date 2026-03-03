import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bookshelf_assessment/core/network/dio_handler.dart';
import 'package:bookshelf_assessment/features/books/data/repositories/books_repository.dart';
import 'package:bookshelf_assessment/features/books/logic/books_cubit.dart';
import 'package:bookshelf_assessment/features/books/logic/books_state.dart';

/// Unit tests for Task 2: BooksCubit + BooksState
///
/// Run these tests to verify your implementation:
///   flutter test test/task2_cubit_test.dart
///
/// NOTE: These tests require Task 1 (BookModel) to be implemented too.
/// If you skipped Task 1, copy the fallback first:
///   cp lib/_fallback/book_model.dart lib/features/books/data/models/book_model.dart
void main() {
  group('BooksState', () {
    test('initial state has correct defaults', () {
      const state = BooksState();
      expect(state.status, BooksStatus.initial);
      expect(state.books, isEmpty);
      expect(state.errorMessage, isNull);
    });

    test('copyWith overrides specified fields', () {
      const state = BooksState();
      final updated = state.copyWith(status: BooksStatus.loading);

      expect(updated.status, BooksStatus.loading);
      expect(updated.books, isEmpty); // unchanged
      expect(updated.errorMessage, isNull); // unchanged
    });

    test('copyWith preserves unspecified fields', () {
      final state = const BooksState().copyWith(
        status: BooksStatus.error,
        errorMessage: 'Something went wrong',
      );
      final updated = state.copyWith(status: BooksStatus.loading);

      expect(updated.status, BooksStatus.loading);
      // errorMessage should be preserved (not reset to null)
      expect(updated.errorMessage, 'Something went wrong');
    });

    test('Equatable: identical states are equal', () {
      const state1 = BooksState();
      const state2 = BooksState();
      expect(state1, equals(state2));
    });
  });

  group('BooksCubit', () {
    late BooksCubit cubit;

    setUp(() {
      final dioHandler = DioHandler();
      final repository = BooksRepository(dioHandler);
      cubit = BooksCubit(repository);
    });

    tearDown(() {
      cubit.close();
    });

    test('initial state is BooksState()', () {
      expect(cubit.state, const BooksState());
      expect(cubit.state.status, BooksStatus.initial);
    });

    blocTest<BooksCubit, BooksState>(
      'loadBooks emits [loading, loaded] with books',
      build: () {
        final dioHandler = DioHandler();
        final repository = BooksRepository(dioHandler);
        return BooksCubit(repository);
      },
      act: (cubit) => cubit.loadBooks(),
      expect: () => [
        isA<BooksState>().having((s) => s.status, 'status', BooksStatus.loading),
        isA<BooksState>()
            .having((s) => s.status, 'status', BooksStatus.loaded)
            .having((s) => s.books.length, 'books count', greaterThan(0)),
      ],
    );
  });
}
