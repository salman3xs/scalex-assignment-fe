import 'package:flutter/material.dart';

class BookStatusButton extends StatelessWidget {
  final bool isRead;
  final VoidCallback onToggle;

  const BookStatusButton({super.key, required this.isRead, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onToggle,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isRead ? const Color(0xFF2ECC71) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isRead ? const Color(0xFF2ECC71) : Theme.of(context).colorScheme.onSurface.withOpacity(0.3),
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isRead ? Icons.check_circle_rounded : Icons.circle_outlined,
              size: 16,
              color: isRead ? Colors.white : Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
            ),
            const SizedBox(width: 6),
            Text(
              isRead ? 'Read' : 'Unread',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: isRead ? Colors.white : Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
