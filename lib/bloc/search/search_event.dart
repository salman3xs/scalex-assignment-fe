part of 'search_bloc.dart';

abstract class SearchEvent extends Equatable {
  const SearchEvent();

  @override
  List<Object?> get props => [];
}

/// Event to search for books by title
class SearchBooks extends SearchEvent {
  final String query;

  const SearchBooks(this.query);

  @override
  List<Object?> get props => [query];
}

/// Event to clear the search results
class ClearSearch extends SearchEvent {}

/// Event to toggle book read status in search results
class ToggleSearchBookStatus extends SearchEvent {
  final String bookKey;

  const ToggleSearchBookStatus(this.bookKey);

  @override
  List<Object?> get props => [bookKey];
}
