import 'package:bookshelf_assessment/core/network/dio_handler.dart';
import 'package:bookshelf_assessment/features/books/data/repositories/books_repository.dart';
import 'package:bookshelf_assessment/features/books/logic/books_cubit.dart';
import 'package:bookshelf_assessment/features/books/ui/screens/books_list_screen.dart';
import 'package:bookshelf_assessment/features/books/ui/widgets/add_book_form.dart';
import 'package:bookshelf_assessment/features/products/data/repositories/products_repository.dart';
import 'package:bookshelf_assessment/features/products/logic/products_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<BooksCubit>(
          create: (context) => BooksCubit(BooksRepository(DioHandler())),
        ),
        BlocProvider<ProductsCubit>(
          create: (context) => ProductsCubit(ProductsRepository(DioHandler())),
        ),
      ],
      child: MaterialApp(
        title: 'Piyush Project',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: BooksListScreen(),
      ),
    );
  }
}
