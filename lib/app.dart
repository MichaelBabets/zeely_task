import 'package:flutter/material.dart';

import 'package:zeely_task/core/theme/app_theme.dart';
import 'package:zeely_task/features/avatars/presentation/pages/avatars_page.dart';
import 'package:zeely_task/l10n/gen/app_localizations.dart';

class ZeelyApp extends StatelessWidget {
  const ZeelyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (BuildContext context) =>
          AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const AvatarsPage(),
    );
  }
}
