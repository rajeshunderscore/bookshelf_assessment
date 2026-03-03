// ignore_for_file: unused_import
import 'package:equatable/equatable.dart';

import '../data/models/book_model.dart';

// ╔══════════════════════════════════════════════════════════════════════╗
// ║  TASK 2 (Part A): State Class Implementation                        ║
// ║                                                                      ║
// ║  Implement BooksStatus enum and BooksState class below.              ║
// ║                                                                      ║
// ║  REFERENCE: See ProductsState in                                     ║
// ║    lib/features/products/logic/products_state.dart                   ║
// ╚══════════════════════════════════════════════════════════════════════╝
//
// Requirements:
// 1. Create a BooksStatus enum with values: initial, loading, loaded, error
//
// 2. Create a BooksState class that:
//    - Extends Equatable
//    - Has fields: status (BooksStatus), books (List<BookModel>), errorMessage (String?)
//    - Has default values: status = initial, books = empty list, errorMessage = null
//    - Has a copyWith method
//    - Overrides props with all fields
//
// ─── YOUR CODE BELOW ───

// TODO: Implement BooksStatus enum

// TODO: Implement BooksState class

// ...existing code...
import 'package:equatable/equatable.dart';

import '../data/models/book_model.dart';

// ╔══════════════════════════════════════════════════════════════════════╗
// ║  TASK 2 (Part A): State Class Implementation                        ║
// ║                                                                      ║
// ║  Implement BooksStatus enum and BooksState class below.              ║
// ║                                                                      ║
// ║  REFERENCE: See ProductsState in                                     ║
// ║    lib/features/products/logic/products_state.dart                   ║
// ╚══════════════════════════════════════════════════════════════════════╝
//
// Requirements:
// 1. Create a BooksStatus enum with values: initial, loading, loaded, error
//
// 2. Create a BooksState class that:
//    - Extends Equatable
//    - Has fields: status (BooksStatus), books (List<BookModel>), errorMessage (String?)
//    - Has default values: status = initial, books = empty list, errorMessage = null
//    - Has a copyWith method
//    - Overrides props with all fields
//
// ─── YOUR CODE BELOW ───

enum BooksStatus { initial, loading, loaded, error }

class BooksState extends Equatable {
  final BooksStatus status;
  final List<BookModel> books;
  final String? errorMessage;

  const BooksState({
    this.status = BooksStatus.initial,
    this.books = const <BookModel>[],
    this.errorMessage,
  });

  BooksState copyWith({
    BooksStatus? status,
    List<BookModel>? books,
    String? errorMessage,
  }) {
    return BooksState(
      status: status ?? this.status,
      books: books ?? this.books,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, books, errorMessage];
}





