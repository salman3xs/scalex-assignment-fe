import 'package:flutter_test/flutter_test.dart';
import 'package:book_library/main.dart';

void main() {
  testWidgets('App launches successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const BookLibraryApp());
    expect(find.text('Book Library'), findsOneWidget);
  });
}
