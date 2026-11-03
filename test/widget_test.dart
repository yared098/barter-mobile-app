import 'package:barter_ethio/main.dart';
import 'package:barter_ethio/providers/locale_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Barter app builds without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [initialLocaleProvider.overrideWithValue('en')],
        child: const BarterApp(),
      ),
    );

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
