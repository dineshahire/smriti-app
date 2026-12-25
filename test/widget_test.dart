import 'package:flutter_test/flutter_test.dart';
import 'package:smriti/app/app.dart';

void main() {
  testWidgets('Home opens with today\'s visit', (tester) async {
    await tester.pumpWidget(const SmritiApp());
    await tester.pumpAndSettle();
    expect(find.text('Start session'), findsOneWidget);
  });
}
