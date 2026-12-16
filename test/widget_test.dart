import 'package:flutter_test/flutter_test.dart';

import 'package:example_app/main.dart';

void main() {
  testWidgets('Home shows title and Profile shows name', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('This is a simple testing app'), findsOneWidget);

    await tester.tap(find.text('Profile').last);
    await tester.pumpAndSettle();

    expect(find.text('test'), findsOneWidget);
  });
}
