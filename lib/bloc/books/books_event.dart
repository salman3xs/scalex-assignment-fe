part of 'books_bloc.dart';

abstract class BooksEvent extends Equatable {
  const BooksEvent();

  @override
  List<Object?> get props => [];
}

/// Event to fetch the initial list of already-read books
class FetchBooks extends BooksEvent {}

/// Event to toggle the read/unread status of a book
class ToggleBookStatus extends BooksEvent {
  final String bookKey;

  const ToggleBookStatus(this.bookKey);

  @override
  List<Object?> get props => [bookKey];
}
