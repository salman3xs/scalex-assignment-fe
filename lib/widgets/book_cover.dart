import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'book_cover_placeholder.dart';

class BookCover extends StatelessWidget {
  final String? coverUrl;

  const BookCover({super.key, required this.coverUrl});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: SizedBox(
        width: 80,
        height: 120,
        child: coverUrl != null
            ? CachedNetworkImage(
                imageUrl: coverUrl!,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.08),
                  child: Center(
                    child: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Theme.of(context).colorScheme.primary.withOpacity(0.4),
                      ),
                    ),
                  ),
                ),
                errorWidget: (context, url, error) => const BookCoverPlaceholder(),
              )
            : const BookCoverPlaceholder(),
      ),
    );
  }
}
