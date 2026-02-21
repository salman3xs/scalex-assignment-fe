import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'app_theme.dart';
import 'bloc/books/books_bloc.dart';
import 'repositories/book_repository.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const BookLibraryApp());
}

class BookLibraryApp extends StatelessWidget {
  const BookLibraryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (context) => BookRepository(),
      child: BlocProvider(
        create: (context) => BooksBloc(bookRepository: context.read<BookRepository>())..add(FetchBooks()),
        child: MaterialApp(
          title: 'Book Library',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          home: const HomeScreen(),
        ),
      ),
    );
  }
}
