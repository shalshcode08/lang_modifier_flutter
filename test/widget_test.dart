import 'package:example_app/l10n/locale_controller.dart';
import 'package:example_app/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // appLocale is a global, so put it back after every test.
  tearDown(() => appLocale.value = const Locale('en'));

  testWidgets('Home shows title and Profile shows name', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('This is a simple testing app'), findsOneWidget);

    await tester.tap(find.text('Profile').last);
    await tester.pumpAndSettle();

    expect(find.text('test'), findsOneWidget);
  });

  testWidgets('Choosing Hindi on Profile switches the whole app', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Profile').last);
    await tester.pumpAndSettle();

    await tester.tap(find.text('App language'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('हिन्दी'));
    await tester.pumpAndSettle();

    // Profile app bar and nav label, nav label for Home, and the Profile rows.
    expect(find.text('प्रोफ़ाइल'), findsNWidgets(2));
    expect(find.text('होम'), findsWidgets);
    expect(find.text('ऐप की भाषा'), findsOneWidget);
    expect(find.text('हिन्दी'), findsOneWidget); // current-language subtitle
    expect(find.text('App language'), findsNothing);

    // Still on the Profile tab, and user data is not translated.
    expect(find.text('test'), findsOneWidget);

    // Home content is translated too.
    await tester.tap(find.text('होम').last);
    await tester.pumpAndSettle();
    expect(find.text('यह एक सरल परीक्षण ऐप है'), findsOneWidget);
    expect(find.text('जारी रखें'), findsOneWidget);
  });
}
