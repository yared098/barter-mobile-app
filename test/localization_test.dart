import 'package:barter_ethio/l10n/app_localizations.dart';
import 'package:barter_ethio/l10n/fallback_localizations_delegate.dart';
import 'package:barter_ethio/providers/locale_provider.dart';
import 'package:barter_ethio/widgets/introduction_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Widget _app(String languageCode) {
  return ProviderScope(
    key: ValueKey(languageCode),
    overrides: [initialLocaleProvider.overrideWithValue(languageCode)],
    child: Consumer(
      builder: (context, ref, _) => MaterialApp(
        locale: ref.watch(localeProvider),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          englishFallbackMaterialLocalizationsDelegate,
          GlobalMaterialLocalizations.delegate,
          englishFallbackWidgetsLocalizationsDelegate,
          GlobalWidgetsLocalizations.delegate,
          englishFallbackCupertinoLocalizationsDelegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: const IntroductionScreen(),
      ),
    ),
  );
}

void main() {
  testWidgets('intro and Material widgets support all five app locales', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});

    for (final languageCode in ['en', 'om', 'am', 'ti', 'so']) {
      await tester.pumpWidget(_app(languageCode));
      await tester.pumpAndSettle();

      final expectedTitle = lookupAppLocalizations(Locale(languageCode))
          .introDiscoverTitle;
      expect(find.text(expectedTitle), findsOneWidget);
    }
  });

  testWidgets('skipping the introduction saves completion', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(_app('en'));
    await tester.pumpAndSettle();

    await tester.tap(
      find.text(lookupAppLocalizations(const Locale('en')).introSkip),
    );
    await tester.pumpAndSettle();

    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getBool('introductionCompleted'), isTrue);
  });

  testWidgets('language picker changes the intro language', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(_app('en'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    expect(find.byType(ListTile), findsNWidgets(5));
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Afaan Oromoo'));
    await tester.pumpAndSettle();

    expect(
      find.text(lookupAppLocalizations(const Locale('om')).introDiscoverTitle),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });
}
