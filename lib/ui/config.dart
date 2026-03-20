import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:phoenix_plevor_check/model/language_model.dart';

const String appInfo =
    'Plevo Check - Version 1.2.15'; // FIXME: implement package info
const bool showApiInterceptor = kDebugMode;
const bool addDefaultPassword = kDebugMode;
const bool autoFillCredentials = true;
const defaultCredentials = {
  'serverName': addDefaultPassword ? 'sample' : '',
  'userName': addDefaultPassword ? 'hpruefer' : '',
  'password': addDefaultPassword ? 'Ax%87654' : '',
};
const languagesProviderUrl = 'https://api.npoint.io/f986683df02a1fe339cb';
List<LanguageModel> languages = [
  LanguageModel(
      name: 'English',
      flag: '🏴󠁧󠁢󠁥󠁮󠁧󠁿',
      locale: const Locale('en', 'GB')),
  LanguageModel(
    locale: const Locale('de', 'DE'),
    name: 'Germany',
    flag: '🇩🇪',
  ),
  LanguageModel(
    locale: const Locale('hu', 'HU'),
    name: 'Hungary',
    flag: '🇭🇺',
  ),
  LanguageModel(
    locale: const Locale('fr', 'FR'),
    name: 'France',
    flag: '🇫🇷',
  ),
];
