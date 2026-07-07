import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('de'),
    Locale('en')
  ];

  /// Button to start playing / confirm dialogs
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get playButton;

  /// Button and screen title for the settings screen
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsButton;

  /// Title of the how-to-play dialog
  ///
  /// In en, this message translates to:
  /// **'How to play'**
  String get howToPlayTitle;

  /// Confirmation button label
  ///
  /// In en, this message translates to:
  /// **'Ok'**
  String get ok;

  /// First how-to-play instruction
  ///
  /// In en, this message translates to:
  /// **'Hold phone landscape facing the describing team.'**
  String get howToPlayStep1;

  /// Second how-to-play instruction
  ///
  /// In en, this message translates to:
  /// **'Twist phone downwards after guessing correctly.'**
  String get howToPlayStep2;

  /// Third how-to-play instruction
  ///
  /// In en, this message translates to:
  /// **'Twist phone upwards to skip.'**
  String get howToPlayStep3;

  /// Settings toggle label for sound effects
  ///
  /// In en, this message translates to:
  /// **'Sound FX'**
  String get soundFx;

  /// Settings toggle label for vibrations
  ///
  /// In en, this message translates to:
  /// **'Vibrations'**
  String get vibrations;

  /// Settings toggle label for app language
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// Back button label
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// Title of the win screen
  ///
  /// In en, this message translates to:
  /// **'Final Score'**
  String get finalScore;

  /// Button to replay the same category
  ///
  /// In en, this message translates to:
  /// **'Play Again'**
  String get playAgain;

  /// Shown briefly when a word is guessed correctly
  ///
  /// In en, this message translates to:
  /// **'Correct'**
  String get correct;

  /// Shown briefly when a word is passed/skipped
  ///
  /// In en, this message translates to:
  /// **'Pass'**
  String get pass;

  /// Instruction shown before the round starts
  ///
  /// In en, this message translates to:
  /// **'Place on forehead'**
  String get placeOnForehead;

  /// Instruction shown to reset the phone to vertical
  ///
  /// In en, this message translates to:
  /// **'Hold vertical'**
  String get holdVertical;

  /// Title of the category selection screen
  ///
  /// In en, this message translates to:
  /// **'Select category'**
  String get selectCategory;

  /// No description provided for @categoryAnimals.
  ///
  /// In en, this message translates to:
  /// **'Animals'**
  String get categoryAnimals;

  /// No description provided for @categoryFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get categoryFood;

  /// No description provided for @categoryMovies.
  ///
  /// In en, this message translates to:
  /// **'Movies'**
  String get categoryMovies;

  /// No description provided for @categoryScience.
  ///
  /// In en, this message translates to:
  /// **'Science'**
  String get categoryScience;

  /// No description provided for @categoryCountries.
  ///
  /// In en, this message translates to:
  /// **'Countries'**
  String get categoryCountries;

  /// No description provided for @categoryFairyTales.
  ///
  /// In en, this message translates to:
  /// **'Fairy Tales'**
  String get categoryFairyTales;

  /// No description provided for @categorySports.
  ///
  /// In en, this message translates to:
  /// **'Sports'**
  String get categorySports;

  /// No description provided for @categoryBrands.
  ///
  /// In en, this message translates to:
  /// **'Brands'**
  String get categoryBrands;

  /// No description provided for @categoryMusic.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get categoryMusic;

  /// No description provided for @categoryMusicals.
  ///
  /// In en, this message translates to:
  /// **'Musicals'**
  String get categoryMusicals;

  /// No description provided for @categoryBibleBooks.
  ///
  /// In en, this message translates to:
  /// **'Bible Books'**
  String get categoryBibleBooks;

  /// No description provided for @categoryBibleStories.
  ///
  /// In en, this message translates to:
  /// **'Bible Stories'**
  String get categoryBibleStories;

  /// No description provided for @categorySportsLegends.
  ///
  /// In en, this message translates to:
  /// **'Sports Legends'**
  String get categorySportsLegends;

  /// No description provided for @categoryCelebrities.
  ///
  /// In en, this message translates to:
  /// **'Celebrities'**
  String get categoryCelebrities;

  /// No description provided for @categoryTvShows.
  ///
  /// In en, this message translates to:
  /// **'TV Shows'**
  String get categoryTvShows;

  /// No description provided for @categoryHarryPotter.
  ///
  /// In en, this message translates to:
  /// **'Harry Potter'**
  String get categoryHarryPotter;

  /// No description provided for @categoryStarWars.
  ///
  /// In en, this message translates to:
  /// **'Star Wars'**
  String get categoryStarWars;

  /// No description provided for @categoryHeroesAndVillains.
  ///
  /// In en, this message translates to:
  /// **'Heroes and Villains'**
  String get categoryHeroesAndVillains;

  /// No description provided for @categoryHistoricalFigures.
  ///
  /// In en, this message translates to:
  /// **'Historical Figures'**
  String get categoryHistoricalFigures;

  /// No description provided for @categoryKaraokeSongs.
  ///
  /// In en, this message translates to:
  /// **'Karaoke Songs'**
  String get categoryKaraokeSongs;

  /// No description provided for @categoryBritishSitcoms.
  ///
  /// In en, this message translates to:
  /// **'British Sitcoms'**
  String get categoryBritishSitcoms;

  /// No description provided for @categoryLiterature.
  ///
  /// In en, this message translates to:
  /// **'Literature'**
  String get categoryLiterature;

  /// No description provided for @categoryVideoGames.
  ///
  /// In en, this message translates to:
  /// **'Video Games'**
  String get categoryVideoGames;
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
      <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
