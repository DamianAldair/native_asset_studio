import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter/material.dart';
import 'package:system_theme/system_theme.dart';
import 'package:window_manager/window_manager.dart';

import 'l10n/generated/app_localizations.dart';
import 'screens/main_screen.dart';
import 'themes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await windowManager.ensureInitialized();

  const size = Size(900, 600);
  windowManager.waitUntilReadyToShow(
    const WindowOptions(
      minimumSize: size,
      size: size,
      center: true,
      title: 'Native Asset Studio',
    ),
    () => Future.wait([
      windowManager.show(),
      windowManager.focus(),
    ]),
  );

  runApp(const NativeAssetStudioApp());
}

class NativeAssetStudioApp extends StatelessWidget {
  const NativeAssetStudioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return SystemThemeBuilder(
      builder: (_, SystemAccentColor color) {
        return AdaptiveTheme(
          light: AppTheme.themeData(color.accent, Brightness.light),
          dark: AppTheme.themeData(color.accent, Brightness.dark),
          initial: AdaptiveThemeMode.system,
          builder: (ThemeData light, ThemeData dark) {
            return MaterialApp(
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              theme: light,
              darkTheme: dark,
              debugShowCheckedModeBanner: false,
              home: const MainScreen(),
            );
          },
        );
      },
    );
  }
}
