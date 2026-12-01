import 'package:barter_ethio/main.dart';
import 'package:barter_ethio/providers/locale_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Barter app builds without crashing', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({'introductionCompleted': true});
    dotenv.loadFromString(envString: 'APP_NAME=Barter Ethio\n');

    await tester.pumpWidget(
      ProviderScope(
        overrides: [initialLocaleProvider.overrideWithValue('en')],
        child: const BarterApp(),
      ),
    );

    expect(find.byType(MaterialApp), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
  });
}
