import 'package:equatable/equatable.dart';

class Book extends Equatable {
  final String title;
  final String authorName;
  final int? firstPublishYear;
  final int? coverId;
  final String key;
  final bool isRead;

  const Book({
    required this.title,
    required this.authorName,
    this.firstPublishYear,
    this.coverId,
    required this.key,
    this.isRead = false,
  });

  /// Creates a Book from the reading log API response
  factory Book.fromReadingLog(Map<String, dynamic> json) {
    final work = json['work'] as Map<String, dynamic>;
    final authorNames = work['author_names'] as List<dynamic>?;

    return Book(
      title: work['title'] ?? 'Unknown Title',
      authorName: (authorNames != null && authorNames.isNotEmpty)
          ? authorNames.first.toString()
          : 'Unknown Author',
      firstPublishYear: work['first_publish_year'] as int?,
      coverId: work['cover_id'] as int?,
      key: work['key'] ?? '',
      isRead: false,
    );
  }

  /// Creates a Book from the search API response
  factory Book.fromSearch(Map<String, dynamic> json) {
    final authorNames = json['author_name'] as List<dynamic>?;

    return Book(
      title: json['title'] ?? 'Unknown Title',
      authorName: (authorNames != null && authorNames.isNotEmpty)
          ? authorNames.first.toString()
          : 'Unknown Author',
      firstPublishYear: json['first_publish_year'] as int?,
      coverId: json['cover_i'] as int?,
      key: json['key'] ?? '',
      isRead: false,
    );
  }

  /// Returns the cover image URL for the book
  String? get coverUrl {
    if (coverId != null) {
      return 'https://covers.openlibrary.org/b/id/$coverId-M.jpg';
    }
    return null;
  }

  /// Creates a copy with toggled read status
  Book copyWith({bool? isRead}) {
    return Book(
      title: title,
      authorName: authorName,
      firstPublishYear: firstPublishYear,
      coverId: coverId,
      key: key,
      isRead: isRead ?? this.isRead,
    );
  }

  @override
  List<Object?> get props => [title, authorName, firstPublishYear, coverId, key, isRead];
}
