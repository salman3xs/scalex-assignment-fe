import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/search/search_bloc.dart';
import '../core/utils/debouncer.dart';
import '../repositories/book_repository.dart';
import '../widgets/search/search_header.dart';
import '../widgets/search/search_initial_view.dart';
import '../widgets/search/search_loading_view.dart';
import '../widgets/search/search_error_view.dart';
import '../widgets/search/search_empty_view.dart';
import '../widgets/search/search_results_list.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final Debouncer _debouncer = Debouncer(duration: const Duration(milliseconds: 500));

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    _debouncer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SearchBloc(bookRepository: context.read<BookRepository>()),
      child: Builder(
        builder: (context) {
          return Scaffold(
            body: SafeArea(
              child: Column(
                children: [
                  SearchHeader(
                    controller: _searchController,
                    focusNode: _focusNode,
                    showClear: _searchController.text.isNotEmpty,
                    onChanged: (query) {
                      setState(() {}); // update clear button visibility
                      final bloc = context.read<SearchBloc>();
                      _debouncer(() {
                        if (query.trim().isNotEmpty) {
                          bloc.add(SearchBooks(query));
                        } else {
                          bloc.add(ClearSearch());
                        }
                      });
                    },
                    onClear: () {
                      _searchController.clear();
                      context.read<SearchBloc>().add(ClearSearch());
                      setState(() {});
                    },
                  ),
                  Expanded(
                    child: BlocBuilder<SearchBloc, SearchState>(
                      builder: (context, state) {
                        return switch (state) {
                          SearchInitial() => const SearchInitialView(),
                          SearchLoading() => const SearchLoadingView(),
                          SearchError(:final message) => SearchErrorView(errorMessage: message),
                          SearchLoaded(:final results, :final query) =>
                            results.isEmpty
                                ? const SearchEmptyView()
                                : SearchResultsList(results: results, query: query),
                        };
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
