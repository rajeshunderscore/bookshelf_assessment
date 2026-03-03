// ignore_for_file: unused_import
import 'package:bookshelf_assessment/features/books/data/models/book_model.dart';
import 'package:bookshelf_assessment/features/books/data/repositories/books_repository.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/repositories/books_repository.dart';
import 'books_state.dart';

// ╔══════════════════════════════════════════════════════════════════════╗
// ║  TASK 2 (Part B): Cubit Implementation (20 marks total for Task 2)  ║
// ║                                                                      ║
// ║  Implement BooksCubit below.                                         ║
// ║                                                                      ║
// ║  REFERENCE: See ProductsCubit in                                     ║
// ║    lib/features/products/logic/products_cubit.dart                   ║
// ╚══════════════════════════════════════════════════════════════════════╝
//
// Requirements:
// 1. Constructor receives BooksRepository as a parameter
// 2. Initial state: const BooksState()
//
// 3. Implement loadBooks() method:
//    - Emit loading state
//    - Call _repository.getBooks()
//    - If result is not null → emit loaded with the books
//    - If result is null → emit error with message 'Failed to load books'
//
// 4. Implement searchBooks(String query) method:
//    - Emit loading state
//    - Call _repository.searchBooks(query)
//    - If result is not null → emit loaded with the results
//    - If result is null → emit error with message 'Search failed'
//
// ─── YOUR CODE BELOW ───

// TODO: Implement BooksCubit class

class BooksCubit extends Cubit<BooksState> {
  final BooksRepository _repository;

  BooksCubit(this._repository) : super(const BooksState());

  Future<void> loadBooks() async {
    emit(state.copyWith(status: BooksStatus.loading));

    final (products, error) = await _repository.getBooks();

    if (products != null) {
      emit(state.copyWith(status: BooksStatus.loaded, products: products));
    } else {
      emit(
        state.copyWith(
          status: BooksStatus.error,
          errorMessage: 'Failed to load products',
        ),
      );
    }
  }

  Future<List<BookModel>?> searchBooks(String query) async {
    emit(state.copyWith(status: BooksStatus.loading));

    final products = await _repository.searchBooks(query);

    if (products != null) {
      emit(state.copyWith(status: BooksStatus.loaded, products: products));
    } else {
      emit(
        state.copyWith(
          status: BooksStatus.error,
          errorMessage: 'Search failed',
        ),
      );
    }
  }
}
