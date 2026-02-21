import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/books/books_bloc.dart';
import '../../models/book.dart';
import '../book_card.dart';

class BooksList extends StatelessWidget {
  final List<Book> books;

  const BooksList({super.key, required this.books});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<BooksBloc>().add(FetchBooks());
      },
      color: Theme.of(context).colorScheme.primary,
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.only(top: 4, bottom: 24),
        itemCount: books.length,
        itemBuilder: (context, index) {
          final book = books[index];
          return BookCard(
            book: book,
            onToggleStatus: () {
              context.read<BooksBloc>().add(ToggleBookStatus(book.key));
            },
          );
        },
      ),
    );
  }
}
