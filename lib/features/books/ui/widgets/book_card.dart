import 'package:flutter/material.dart';

// NOTE: This import will show an error until you implement BookModel (Task 1).
// Complete Task 1 first.
import '../../data/models/book_model.dart';

/// Pre-built BookCard widget. DO NOT MODIFY.
///
/// Use this widget in your BooksListScreen (Task 4).
/// Just pass it a BookModel: BookCard(book: myBook)
class BookCard extends StatelessWidget {
  final BookModel book;

  const BookCard({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor:
              book.isAvailable ? Colors.green.shade100 : Colors.red.shade100,
          child: Icon(
            book.isAvailable ? Icons.book : Icons.book_outlined,
            color: book.isAvailable ? Colors.green.shade700 : Colors.red,
          ),
        ),
        title: Text(
          book.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text('${book.authorName} · ${book.publishedAt.year}'),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.star, size: 16, color: Colors.amber),
                const SizedBox(width: 4),
                Text(
                  book.rating.toStringAsFixed(1),
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              '${book.borrowCount} borrows',
              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }
}
