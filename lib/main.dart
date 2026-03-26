import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';
import 'app.dart';
import 'core/core.dart';
import 'core/settings/l10n/l10n.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  runApp(
    ProviderScope(
      overrides: [envConfigProvider.overrideWithValue(EnvConfig.staging)],
      child: EasyLocalization(
        supportedLocales: languages
            .map(
              (e) => Locale(
                e['code']!.split('-').first,
                e['code']!.split('-').last,
              ),
            )
            .toList(),
        path: 'assets/translations',
        fallbackLocale: const Locale('en', 'US'),
        child: const App(env: EnvConfig.staging),
      ),
    ),
  );
}
