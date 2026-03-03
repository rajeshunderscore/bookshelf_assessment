import 'package:bookshelf_assessment/core/network/dio_handler.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/books/data/repositories/books_repository.dart';
import 'features/books/logic/books_cubit.dart';
import 'features/books/ui/screens/books_list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bookshelf',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: BlocProvider<BooksCubit>(
        create: (context) => BooksCubit(BooksRepository(DioHandler())),
        child: const BooksListScreen(),
      ),
    );
  }
}