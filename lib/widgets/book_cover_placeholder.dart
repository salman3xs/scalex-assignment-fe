import 'package:flutter/material.dart';

class BookCoverPlaceholder extends StatelessWidget {
  const BookCoverPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Theme.of(context).colorScheme.primary.withOpacity(0.15),
            Theme.of(context).colorScheme.secondary.withOpacity(0.15),
          ],
        ),
      ),
      child: Center(
        child: Icon(Icons.menu_book_rounded, size: 32, color: Theme.of(context).colorScheme.primary.withOpacity(0.4)),
      ),
    );
  }
}
