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
      appBar: AppBar(
        title: const Text('Books'),
      ),
      body: BlocBuilder<BooksCubit, BooksState>(
        builder: (context, state) {
          if (state.status == BooksStatus.initial) {
            context.read<BooksCubit>().loadBooks();
            return const SizedBox.shrink();
          }
          if (state.status == BooksStatus.loading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          if (state.status == BooksStatus.error) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min, 
                children: [
                  Text(state.errorMessage ?? 'An error occurred'),
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: () => context.read<BooksCubit>().loadBooks(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }
          if (state.status == BooksStatus.loaded) {
            if (state.books.isEmpty) {
              return const Center(
                child: Text('Task 4: Implement BooksListScreen'),
              );
            }
            return ListView.builder(
            itemCount: state.books.length,
            itemBuilder: (context, index) {
              final book = state.books[index];
              return BookCard(book: book);
            },
          );
          }return const SizedBox.shrink();
        },
      ),
    );
  }
}
