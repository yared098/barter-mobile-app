import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

class EnglishFallbackLocalizationsDelegate<T> extends LocalizationsDelegate<T> {
  const EnglishFallbackLocalizationsDelegate(this.delegate);

  final LocalizationsDelegate<T> delegate;

  static const _fallbackLanguageCodes = {'om', 'ti', 'so'};

  @override
  bool isSupported(Locale locale) =>
      _fallbackLanguageCodes.contains(locale.languageCode);

  @override
  Future<T> load(Locale locale) => delegate.load(const Locale('en'));

  @override
  bool shouldReload(EnglishFallbackLocalizationsDelegate<T> old) => false;
}

const englishFallbackMaterialLocalizationsDelegate =
    EnglishFallbackLocalizationsDelegate<MaterialLocalizations>(
      GlobalMaterialLocalizations.delegate,
    );
const englishFallbackWidgetsLocalizationsDelegate =
    EnglishFallbackLocalizationsDelegate<WidgetsLocalizations>(
      GlobalWidgetsLocalizations.delegate,
    );
const englishFallbackCupertinoLocalizationsDelegate =
    EnglishFallbackLocalizationsDelegate<CupertinoLocalizations>(
      GlobalCupertinoLocalizations.delegate,
    );
