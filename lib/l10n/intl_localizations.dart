import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'intl_localizations_en.dart';
import 'intl_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/intl_localizations.dart';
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
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('pt'),
    Locale('pt', 'BR'),
  ];

  /// Application name
  ///
  /// In en, this message translates to:
  /// **'Suite - Card Games'**
  String get appName;

  /// Application version
  ///
  /// In en, this message translates to:
  /// **'1.0.0'**
  String get appVersion;

  /// Confirmation button
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// Cancel button
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Save button
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// Edit button
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// Delete button
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// Loading text
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// Error text
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// Success text
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get success;

  /// Message to add all information
  ///
  /// In en, this message translates to:
  /// **'Add all information'**
  String get addAllInformation;

  /// I Never game title
  ///
  /// In en, this message translates to:
  /// **'I never:'**
  String get euNunca;

  /// Suite 14
  ///
  /// In en, this message translates to:
  /// **'Suite 14'**
  String get app14;

  /// Suite 69 name
  ///
  /// In en, this message translates to:
  /// **'Suite 69'**
  String get app69;

  /// Suite 51 name
  ///
  /// In en, this message translates to:
  /// **'Suite 51'**
  String get app51;

  /// Application title
  ///
  /// In en, this message translates to:
  /// **'Suite - Card Games'**
  String get suiteGames;

  /// First onboarding screen title
  ///
  /// In en, this message translates to:
  /// **'Welcome to Suite'**
  String get onboardingWelcomeTitle;

  /// First onboarding screen description
  ///
  /// In en, this message translates to:
  /// **'Discover a new way to connect through the most fun and interactive card games.'**
  String get onboardingWelcomeDescription;

  /// Second onboarding screen title
  ///
  /// In en, this message translates to:
  /// **'Games for Everyone'**
  String get onboardingSecondTitle;

  /// Second onboarding screen description
  ///
  /// In en, this message translates to:
  /// **'From couple games to parties with friends, we have the perfect game for every occasion.'**
  String get onboardingSecondDescription;

  /// Third onboarding screen title
  ///
  /// In en, this message translates to:
  /// **'Special Moments'**
  String get onboardingThirdTitle;

  /// Third onboarding screen description
  ///
  /// In en, this message translates to:
  /// **'Create unforgettable memories with our games that promote connection and fun.'**
  String get onboardingThirdDescription;

  /// Fourth onboarding screen title
  ///
  /// In en, this message translates to:
  /// **'Complete Support'**
  String get onboardingFourthTitle;

  /// Fourth onboarding screen description
  ///
  /// In en, this message translates to:
  /// **'We offer emotional and spiritual support to make your experience even more special.'**
  String get onboardingFourthDescription;

  /// Fifth onboarding screen title
  ///
  /// In en, this message translates to:
  /// **'A Complete Journey'**
  String get onboardingFifthTitle;

  /// Fifth onboarding screen description
  ///
  /// In en, this message translates to:
  /// **'Start your journey now and discover a world of possibilities through our games.'**
  String get onboardingFifthDescription;

  /// Simple greeting
  ///
  /// In en, this message translates to:
  /// **'Hello'**
  String get hello;

  /// Greeting with user name
  ///
  /// In en, this message translates to:
  /// **'Welcome, {name}!'**
  String greeting(String name);

  /// Welcome message with app name
  ///
  /// In en, this message translates to:
  /// **'Welcome to {appName}'**
  String welcome(String appName);

  /// Item counter with pluralization
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No items} =1{1 item} other{{count} items}}'**
  String itemCount(int count);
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
      <String>['en', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'BR':
            return AppLocalizationsPtBr();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
