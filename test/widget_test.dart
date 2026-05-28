
import 'package:flutter_test/flutter_test.dart';
import 'package:bookhiv/main.dart';

void main() {
  testWidgets('Login screen renders', (WidgetTester tester) async {
    await tester.pumpWidget(const LibraryApp());

    // Verify that the login screen title 'Digital Curator' exists.
    expect(find.text('Digital Curator'), findsWidgets);
  });
}
