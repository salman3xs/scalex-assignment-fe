import '../core/network/api_client.dart';
import '../models/book.dart';

class BookRepository {
  final _dio = ApiClient().dio;

  /// Fetches already-read books from the Open Library reading log API
  Future<List<Book>> fetchAlreadyReadBooks() async {
    final response = await _dio.get('https://openlibrary.org/people/mekBot/books/already-read.json');

    final data = response.data as Map<String, dynamic>;
    final entries = data['reading_log_entries'] as List<dynamic>;

    return entries.map((entry) => Book.fromReadingLog(entry)).toList();
  }

  /// Searches books by title using the Open Library Search API
  Future<List<Book>> searchBooks(String query) async {
    if (query.trim().isEmpty) return [];

    final response = await _dio.get(
      'https://openlibrary.org/search.json',
      queryParameters: {'title': query, 'limit': 20, 'fields': 'key,title,author_name,first_publish_year,cover_i'},
    );

    final data = response.data as Map<String, dynamic>;
    final docs = data['docs'] as List<dynamic>;

    return docs.map((doc) => Book.fromSearch(doc)).toList();
  }
}
