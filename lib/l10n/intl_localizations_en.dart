// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'intl_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Suite - Card Games';

  @override
  String get appVersion => '1.0.0';

  @override
  String get confirm => 'Confirm';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Delete';

  @override
  String get loading => 'Loading...';

  @override
  String get error => 'Error';

  @override
  String get success => 'Success';

  @override
  String get addAllInformation => 'Add all information';

  @override
  String get euNunca => 'I never:';

  @override
  String get app14 => 'Suite 14';

  @override
  String get app69 => 'Suite 69';

  @override
  String get app51 => 'Suite 51';

  @override
  String get suiteGames => 'Suite - Card Games';

  @override
  String get onboardingWelcomeTitle => 'Welcome to Suite';

  @override
  String get onboardingWelcomeDescription =>
      'Discover a new way to connect through the most fun and interactive card games.';

  @override
  String get onboardingSecondTitle => 'Games for Everyone';

  @override
  String get onboardingSecondDescription =>
      'From couple games to parties with friends, we have the perfect game for every occasion.';

  @override
  String get onboardingThirdTitle => 'Special Moments';

  @override
  String get onboardingThirdDescription =>
      'Create unforgettable memories with our games that promote connection and fun.';

  @override
  String get onboardingFourthTitle => 'Complete Support';

  @override
  String get onboardingFourthDescription =>
      'We offer emotional and spiritual support to make your experience even more special.';

  @override
  String get onboardingFifthTitle => 'A Complete Journey';

  @override
  String get onboardingFifthDescription =>
      'Start your journey now and discover a world of possibilities through our games.';

  @override
  String get hello => 'Hello';

  @override
  String greeting(String name) {
    return 'Welcome, $name!';
  }

  @override
  String welcome(String appName) {
    return 'Welcome to $appName';
  }

  @override
  String itemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }
}
