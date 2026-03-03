// ignore_for_file: unused_import
import 'package:bookshelf_assessment/features/books/data/models/book_model.dart';

// ╔══════════════════════════════════════════════════════════════════════╗
// ║  TASK 6: Extension Methods (15 marks)                               ║
// ║                                                                      ║
// ║  Implement the extension methods below. Each method has a doc        ║
// ║  comment explaining exactly what it should do.                       ║
// ║                                                                      ║
// ║  Extensions are used throughout our codebase to keep widgets clean   ║
// ║  and add reusable behavior to existing types.                        ║
// ╚══════════════════════════════════════════════════════════════════════╝
//
// PREREQUISITE: Complete Task 1 (BookModel) before starting this task.

// ─── Extension on BookModel ───

extension BookModelExtensions on BookModel {
  /// Returns "X.X / 5.0" formatted string.
  
  String get formattedRating => '${rating.toStringAsFixed(1)} / 5.0';

  bool get isHighlyRated => rating >= 4.0;

  int get publicationYear => publishedAt.year;
}



extension BookListExtensions on List<BookModel> {
  /// Returns a new list containing only available books (isAvailable == true).
  
  List<BookModel> get availableBooks =>
      where((book) => book.isAvailable).toList(growable: false);

  /// Returns a new list sorted by rating in descending order (highest first).
  ///  Must NOT mutate the original list — return a new sorted copy.
  List<BookModel> get sortedByRating {
    final copy = List<BookModel>.from(this);
    copy.sort((a, b) => b.rating.compareTo(a.rating));
    return copy;
  }

  /// Returns the first book with the given id, or null if not found.
  /// Must NOT throw an exception if no book matches.
  BookModel? findById(int id) {
    for (final book in this) {
      if (book.id == id) return book;
    }
    return null;
  }
}



extension StringBookExtensions on String {
  /// Returns true if this string is a valid ISBN-13.
 
  bool get isValidIsbn13 {
   
    if (!RegExp(r'^[0-9-]+$').hasMatch(this)) return false;
    final cleaned = replaceAll('-', '');
    return RegExp(r'^\d{13}$').hasMatch(cleaned);
  }
}

