import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../models/book.dart';
import '../../repositories/book_repository.dart';

part 'search_event.dart';
part 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final BookRepository _bookRepository;

  SearchBloc({required BookRepository bookRepository})
    : _bookRepository = bookRepository,
      super(const SearchInitial()) {
    on<SearchBooks>(_onSearchBooks);
    on<ClearSearch>(_onClearSearch);
    on<ToggleSearchBookStatus>(_onToggleSearchBookStatus);
  }

  Future<void> _onSearchBooks(SearchBooks event, Emitter<SearchState> emit) async {
    if (event.query.trim().isEmpty) {
      emit(const SearchInitial());
      return;
    }

    emit(SearchLoading(query: event.query));

    try {
      final results = await _bookRepository.searchBooks(event.query);
      emit(SearchLoaded(results: results, query: event.query));
    } catch (e) {
      emit(SearchError(message: e.toString()));
    }
  }

  void _onClearSearch(ClearSearch event, Emitter<SearchState> emit) {
    emit(const SearchInitial());
  }

  void _onToggleSearchBookStatus(ToggleSearchBookStatus event, Emitter<SearchState> emit) {
    final currentState = state;
    if (currentState is SearchLoaded) {
      final updatedResults = currentState.results.map((book) {
        if (book.key == event.bookKey) {
          return book.copyWith(isRead: !book.isRead);
        }
        return book;
      }).toList();

      emit(currentState.copyWith(results: updatedResults));
    }
  }
}
