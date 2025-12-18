import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('es')];

  /// No description provided for @adaptiveIcon.
  ///
  /// In es, this message translates to:
  /// **'Ícono adaptativo'**
  String get adaptiveIcon;

  /// No description provided for @adaptiveIconBackground.
  ///
  /// In es, this message translates to:
  /// **'Fondo de ícono adaptativo'**
  String get adaptiveIconBackground;

  /// No description provided for @adaptiveIconForeground.
  ///
  /// In es, this message translates to:
  /// **'Primer plano de ícono adaptativo'**
  String get adaptiveIconForeground;

  /// No description provided for @adaptiveIconForegroundMonochrome.
  ///
  /// In es, this message translates to:
  /// **'Primer plano monocromático de ícono adaptativo'**
  String get adaptiveIconForegroundMonochrome;

  /// No description provided for @android.
  ///
  /// In es, this message translates to:
  /// **'Android'**
  String get android;

  /// No description provided for @background.
  ///
  /// In es, this message translates to:
  /// **'Fondo'**
  String get background;

  /// No description provided for @backgroundDark.
  ///
  /// In es, this message translates to:
  /// **'Fondo (Oscuro)'**
  String get backgroundDark;

  /// No description provided for @brand.
  ///
  /// In es, this message translates to:
  /// **'Marca'**
  String get brand;

  /// No description provided for @brandDark.
  ///
  /// In es, this message translates to:
  /// **'Marca (Oscuro)'**
  String get brandDark;

  /// No description provided for @cancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancel;

  /// No description provided for @circle.
  ///
  /// In es, this message translates to:
  /// **'Círculo'**
  String get circle;

  /// No description provided for @color.
  ///
  /// In es, this message translates to:
  /// **'Color'**
  String get color;

  /// No description provided for @colorDark.
  ///
  /// In es, this message translates to:
  /// **'Color (Oscuro)'**
  String get colorDark;

  /// No description provided for @darkMode.
  ///
  /// In es, this message translates to:
  /// **'Modo oscuro'**
  String get darkMode;

  /// No description provided for @done.
  ///
  /// In es, this message translates to:
  /// **'Listo'**
  String get done;

  /// No description provided for @fullImage.
  ///
  /// In es, this message translates to:
  /// **'Imagen completa'**
  String get fullImage;

  /// No description provided for @fullScreen.
  ///
  /// In es, this message translates to:
  /// **'Pantalla completa'**
  String get fullScreen;

  /// No description provided for @generateFiles.
  ///
  /// In es, this message translates to:
  /// **'Generar archivos'**
  String get generateFiles;

  /// No description provided for @googlePlayStore.
  ///
  /// In es, this message translates to:
  /// **'Google Play Store'**
  String get googlePlayStore;

  /// No description provided for @googlePlayStoreIcon.
  ///
  /// In es, this message translates to:
  /// **'Ícono de Google Play Store'**
  String get googlePlayStoreIcon;

  /// No description provided for @icon.
  ///
  /// In es, this message translates to:
  /// **'Ícono'**
  String get icon;

  /// No description provided for @image.
  ///
  /// In es, this message translates to:
  /// **'Imagen'**
  String get image;

  /// No description provided for @imageDark.
  ///
  /// In es, this message translates to:
  /// **'Imagen (Oscuro)'**
  String get imageDark;

  /// No description provided for @info.
  ///
  /// In es, this message translates to:
  /// **'Información'**
  String get info;

  /// No description provided for @inset.
  ///
  /// In es, this message translates to:
  /// **'Borde'**
  String get inset;

  /// No description provided for @launcherIcons.
  ///
  /// In es, this message translates to:
  /// **'Íconos'**
  String get launcherIcons;

  /// No description provided for @legacy.
  ///
  /// In es, this message translates to:
  /// **'Heredado'**
  String get legacy;

  /// No description provided for @legacyIcons.
  ///
  /// In es, this message translates to:
  /// **'Íconos heredados (API <= 25)'**
  String get legacyIcons;

  /// No description provided for @monochrome.
  ///
  /// In es, this message translates to:
  /// **'Monocromático'**
  String get monochrome;

  /// No description provided for @noOutputIconsMsg.
  ///
  /// In es, this message translates to:
  /// **'Se necesita establecer el archivo del ícono heredado o los archivos de primer plano y fondo del ícono adaptativo para generar una salida.'**
  String get noOutputIconsMsg;

  /// No description provided for @noOutputSplashMsg.
  ///
  /// In es, this message translates to:
  /// **'Se necesita establecer el archivo del imagen para generar una salida.'**
  String get noOutputSplashMsg;

  /// No description provided for @ok.
  ///
  /// In es, this message translates to:
  /// **'Aceptar'**
  String get ok;

  /// No description provided for @roundedSquare.
  ///
  /// In es, this message translates to:
  /// **'Cuadrado redondeado'**
  String get roundedSquare;

  /// No description provided for @roundIcon.
  ///
  /// In es, this message translates to:
  /// **'Ícono redondeado'**
  String get roundIcon;

  /// No description provided for @roundLegacy.
  ///
  /// In es, this message translates to:
  /// **'Heredado redondo'**
  String get roundLegacy;

  /// No description provided for @selectX.
  ///
  /// In es, this message translates to:
  /// **'Seleccione: {text}'**
  String selectX(String text);

  /// No description provided for @showSafeZone.
  ///
  /// In es, this message translates to:
  /// **'Mostrar zona segura'**
  String get showSafeZone;

  /// No description provided for @size.
  ///
  /// In es, this message translates to:
  /// **'Tamaño'**
  String get size;

  /// No description provided for @splashScreen.
  ///
  /// In es, this message translates to:
  /// **'Splash'**
  String get splashScreen;

  /// No description provided for @square.
  ///
  /// In es, this message translates to:
  /// **'Cuadrado'**
  String get square;

  /// No description provided for @squircle.
  ///
  /// In es, this message translates to:
  /// **'Circulo cuadrado'**
  String get squircle;

  /// No description provided for @successfullyOutputMsg.
  ///
  /// In es, this message translates to:
  /// **'Se han generados los archivos.'**
  String get successfullyOutputMsg;

  /// No description provided for @unset.
  ///
  /// In es, this message translates to:
  /// **'No asignar'**
  String get unset;

  /// No description provided for @whiteSafeZone.
  ///
  /// In es, this message translates to:
  /// **'Zona segura blanca'**
  String get whiteSafeZone;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
