// ignore_for_file: unused_import
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../logic/books_cubit.dart';
import '../../logic/books_state.dart';
import '../widgets/book_card.dart';

// ╔══════════════════════════════════════════════════════════════════════╗
// ║  TASK 4: UI Widget with BlocBuilder (20 marks)                      ║
// ║                                                                      ║
// ║  Build the BooksListScreen widget below.                             ║
// ║                                                                      ║
// ║  REFERENCE: See ProductsListScreen in                                ║
// ║    lib/features/products/ui/screens/products_list_screen.dart        ║
// ╚══════════════════════════════════════════════════════════════════════╝
//
// Requirements:
// 1. Call context.read<BooksCubit>().loadBooks() when state is initial
//
// 2. Use BlocBuilder<BooksCubit, BooksState> to build UI based on state:
//    - BooksStatus.initial → trigger loadBooks(), show empty SizedBox
//    - BooksStatus.loading → show centered CircularProgressIndicator
//    - BooksStatus.error   → show error message + 'Retry' TextButton
//    - BooksStatus.loaded  → show ListView.builder with BookCard widgets
//
// 3. Wrap everything in a Scaffold with an AppBar titled 'Books'
//
// PREREQUISITE: Complete Tasks 1, 2, and 3 before starting this task.
//
// ─── YOUR CODE BELOW ───
class BooksListScreen extends StatelessWidget {
  const BooksListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<BooksCubit, BooksState>(
        builder: (context, state) {
          // Initial state — trigger the load
          if (state.status == BooksStatus.initial) {
            context.read<BooksCubit>().loadBooks();
            return const SizedBox.shrink();
          }

          // Loading state — show spinner
          if (state.status == BooksStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          // Error state — show message + retry
          if (state.status == BooksStatus.error) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(
                    state.errorMessage ?? 'Something went wrong',
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: () =>
                        context.read<BooksCubit>().loadBooks(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          // Loaded state — show list
          return ListView.builder(
            itemCount: state.books.length,
            itemBuilder: (context, index) {
              return BookCard(book: state.books[index]);
            },
          );
        },
      )
    );
  }
}

// class BooksListScreen extends StatelessWidget {
//   const BooksListScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     // TODO: Implement this screen
//     return const Scaffold(
//       body: Center(
//         child: Text('Task 4: Implement BooksListScreen'),
//       ),
//     );
//   }
// }