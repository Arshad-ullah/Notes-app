import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('app shows notes screen', (tester) async {
    await tester.pumpAndSettle();

    expect(find.text('Offline Notes'), findsOneWidget);
  });
}
