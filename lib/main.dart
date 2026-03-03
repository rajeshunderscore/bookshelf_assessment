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

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BookShelf Assessment',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: BlocProvider<BooksCubit>(
        create: (_) => BooksCubit(BooksRepository(DioHandler())),
        child: const BooksListScreen(),
      ),
    );
  }
}
