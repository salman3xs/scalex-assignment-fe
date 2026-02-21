part of 'search_bloc.dart';

sealed class SearchState extends Equatable {
  const SearchState();

  @override
  List<Object?> get props => [];
}

class SearchInitial extends SearchState {
  const SearchInitial();
}

class SearchLoading extends SearchState {
  final String query;

  const SearchLoading({required this.query});

  @override
  List<Object?> get props => [query];
}

class SearchLoaded extends SearchState {
  final List<Book> results;
  final String query;

  const SearchLoaded({required this.results, required this.query});

  SearchLoaded copyWith({List<Book>? results, String? query}) {
    return SearchLoaded(results: results ?? this.results, query: query ?? this.query);
  }

  @override
  List<Object?> get props => [results, query];
}

class SearchError extends SearchState {
  final String message;

  const SearchError({required this.message});

  @override
  List<Object?> get props => [message];
}
