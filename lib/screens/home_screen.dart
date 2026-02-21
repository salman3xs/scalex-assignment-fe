import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/books/books_bloc.dart';
import '../widgets/home/home_header.dart';
import '../widgets/home/books_loading_view.dart';
import '../widgets/home/books_error_view.dart';
import '../widgets/home/books_empty_view.dart';
import '../widgets/home/books_list.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HomeHeader(),
            Expanded(
              child: BlocBuilder<BooksBloc, BooksState>(
                builder: (context, state) {
                  return switch (state) {
                    BooksInitial() => const BooksLoadingView(),
                    BooksLoading() => const BooksLoadingView(),
                    BooksError error => BooksErrorView(errorMessage: error.message),
                    BooksLoaded loaded =>
                      loaded.books.isEmpty ? const BooksEmptyView() : BooksList(books: loaded.books),
                  };
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
