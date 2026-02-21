import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/search/search_bloc.dart';
import '../../models/book.dart';
import '../book_card.dart';

class SearchResultsList extends StatelessWidget {
  final List<Book> results;
  final String query;

  const SearchResultsList({super.key, required this.results, required this.query});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Text(
            '${results.length} results for "$query"',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.only(top: 4, bottom: 24),
            itemCount: results.length,
            itemBuilder: (context, index) {
              final book = results[index];
              return BookCard(
                book: book,
                onToggleStatus: () {
                  context.read<SearchBloc>().add(ToggleSearchBookStatus(book.key));
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
