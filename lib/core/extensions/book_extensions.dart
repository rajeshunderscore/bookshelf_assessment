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
  /// Example: if rating is 4.5, returns "4.5 / 5.0"
  /// Example: if rating is 3.0, returns "3.0 / 5.0"
  String get formattedRating => '${rating.toStringAsFixed(1)} / 5.0';

  /// Returns true if this book's rating is 4.0 or above.
  bool get isHighlyRated => rating >= 4.0;

  /// Returns the publication year as an int.
  /// Example: if publishedAt is DateTime(2008, 8, 1), returns 2008
  int get publicationYear => publishedAt.year;
}

// ─── Extension on List<BookModel> ───

extension BookListExtensions on List<BookModel> {
  /// Returns a new list containing only available books (isAvailable == true).
  /// Must NOT modify the original list.
  List<BookModel> get availableBooks => where((book)=>book.isAvailable).toList();

  /// Returns a new list sorted by rating in descending order (highest first).
  /// IMPORTANT: Must NOT mutate the original list — return a new sorted copy.
  List<BookModel> get sortedByRating{
    final list=List<BookModel>.from(this);
    list.sort((a,b)=>b.rating.compareTo(a.rating)); 
    return list;
  }

  /// Returns the first book with the given id, or null if not found.
  /// Must NOT throw an exception if no book matches.
  BookModel? findById(int id){
    try{
      return firstWhere((book)=>book.id==id);
    } catch (e){
      return null;
    }
  }
}

// ─── Extension on String ───

extension StringBookExtensions on String {
  /// Returns true if this string is a valid ISBN-13.
  ///
  /// ISBN-13 rules:
  /// - Must contain exactly 13 digits
  /// - May optionally contain hyphens between groups
  /// - No other characters allowed
  ///
  /// Valid: "9780132350884", "978-0-13-235088-4"
  /// Invalid: "978013235", "978-ABC-1234567", "12345"
  bool get isValidIsbn13{
    final deleted=replaceAll('-','');
    final reg=RegExp(r'^\d{13}$');
    return reg.hasMatch(deleted);
  }
}
