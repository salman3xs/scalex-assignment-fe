import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../models/book.dart';
import '../../repositories/book_repository.dart';

part 'books_event.dart';
part 'books_state.dart';

class BooksBloc extends Bloc<BooksEvent, BooksState> {
  final BookRepository _bookRepository;

  BooksBloc({required BookRepository bookRepository}) : _bookRepository = bookRepository, super(const BooksInitial()) {
    on<FetchBooks>(_onFetchBooks);
    on<ToggleBookStatus>(_onToggleBookStatus);
  }

  Future<void> _onFetchBooks(FetchBooks event, Emitter<BooksState> emit) async {
    emit(const BooksLoading());

    try {
      final books = await _bookRepository.fetchAlreadyReadBooks();
      emit(BooksLoaded(books: books));
    } catch (e) {
      emit(BooksError(message: e.toString()));
    }
  }

  void _onToggleBookStatus(ToggleBookStatus event, Emitter<BooksState> emit) {
    final currentState = state;
    if (currentState is BooksLoaded) {
      final updatedBooks = currentState.books.map((book) {
        if (book.key == event.bookKey) {
          return book.copyWith(isRead: !book.isRead);
        }
        return book;
      }).toList();

      emit(currentState.copyWith(books: updatedBooks));
    }
  }
}
