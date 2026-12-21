import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_cs.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_nb.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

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
    Locale('cs'),
    Locale('da'),
    Locale('de'),
    Locale('el'),
    Locale('en'),
    Locale('es'),
    Locale('fi'),
    Locale('fr'),
    Locale('hi'),
    Locale('hu'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('nb'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ro'),
    Locale('ru'),
    Locale('sv'),
    Locale('th'),
    Locale('tr'),
    Locale('uk'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant')
  ];

  /// Title of the settings page; also the cheat-sheet result of 'Hold anywhere' and the onboarding step title. Large heading, max ~16 chars.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// Settings row that opens the list of all gestures. Max ~24 chars.
  ///
  /// In en, this message translates to:
  /// **'Cheat sheet'**
  String get settingsCheatSheet;

  /// Settings row that opens Android's 'default home app' system setting. Max ~26 chars.
  ///
  /// In en, this message translates to:
  /// **'Set default launcher'**
  String get settingsSetDefaultLauncher;

  /// Small gray section header in settings, above rows for shortcut count, swipe apps and top-row widgets. Max ~24 chars.
  ///
  /// In en, this message translates to:
  /// **'App shortcuts'**
  String get settingsSectionAppShortcuts;

  /// Settings row: how many app shortcuts the home screen shows (a number 0–8 is shown next to it). Max ~22 chars.
  ///
  /// In en, this message translates to:
  /// **'App number'**
  String get settingsAppNumber;

  /// Gesture name: swiping left on the home screen opens an app the user chose. Used as a settings row and in the cheat sheet. Max ~18 chars.
  ///
  /// In en, this message translates to:
  /// **'Swipe left'**
  String get settingsSwipeLeft;

  /// Gesture name: swiping right on the home screen opens an app the user chose. Used as a settings row and in the cheat sheet. Max ~18 chars.
  ///
  /// In en, this message translates to:
  /// **'Swipe right'**
  String get settingsSwipeRight;

  /// Settings row for the clock widget in the top row of the home screen (toggle on/off, choose which app opens). Max ~18 chars.
  ///
  /// In en, this message translates to:
  /// **'Clock'**
  String get settingsClock;

  /// Settings row for the temperature widget in the top row (toggle on/off, choose which app opens). Max ~18 chars.
  ///
  /// In en, this message translates to:
  /// **'Weather'**
  String get settingsWeather;

  /// Settings row for the battery widget in the top row (toggle on/off, choose which app opens). Max ~18 chars.
  ///
  /// In en, this message translates to:
  /// **'Battery'**
  String get settingsBattery;

  /// Settings row for the next-calendar-event widget in the top row (toggle on/off, choose which app opens). Max ~18 chars.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get settingsCalendar;

  /// Small gray section header in settings, above font size and colors. Max ~24 chars.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsSectionAppearance;

  /// Settings row; tapping cycles the text size S → M → L. Max ~22 chars.
  ///
  /// In en, this message translates to:
  /// **'Font size'**
  String get settingsFontSize;

  /// Value next to 'Font size': small. 1–2 characters only, like a clothing size.
  ///
  /// In en, this message translates to:
  /// **'S'**
  String get fontSizeSmall;

  /// Value next to 'Font size': medium. 1–2 characters only, like a clothing size.
  ///
  /// In en, this message translates to:
  /// **'M'**
  String get fontSizeMedium;

  /// Value next to 'Font size': large. 1–2 characters only, like a clothing size.
  ///
  /// In en, this message translates to:
  /// **'L'**
  String get fontSizeLarge;

  /// Settings row and dialog title: pick the home screen background color. Max ~24 chars.
  ///
  /// In en, this message translates to:
  /// **'Background color'**
  String get settingsBackgroundColor;

  /// Settings row and dialog title: pick the color of the text typed into app search. Max ~24 chars.
  ///
  /// In en, this message translates to:
  /// **'Search color'**
  String get settingsSearchColor;

  /// Small gray section header in settings for miscellaneous rows. Max ~24 chars.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get settingsSectionOther;

  /// Settings toggle: open the keyboard automatically when the app search opens. Max ~24 chars.
  ///
  /// In en, this message translates to:
  /// **'Keyboard on search'**
  String get settingsKeyboardOnSearch;

  /// Settings row and page title: apps the user hid from the search list. Max ~22 chars.
  ///
  /// In en, this message translates to:
  /// **'Hidden apps'**
  String get settingsHiddenApps;

  /// Settings row and page title for the other apps of the Mars family ('Mars' is a brand name, keep it). Also the cheat-sheet result of swiping down. Max ~22 chars.
  ///
  /// In en, this message translates to:
  /// **'Mars apps'**
  String get settingsMarsApps;

  /// Settings row that opens the About page. Max ~22 chars.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAbout;

  /// Shown in an empty app shortcut slot and under a settings row when no app is chosen yet. Max ~16 chars.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get notSet;

  /// Dialog button: close without changing anything. Max ~12 chars.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Button: confirm and close (color dialogs, last onboarding step). Max ~10 chars.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// Dialog button: go back to the default (color, original app name). Max ~12 chars.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// Title of the dialog shown before the weather widget is turned on for the first time. Max ~30 chars.
  ///
  /// In en, this message translates to:
  /// **'Enable Weather?'**
  String get weatherDialogTitle;

  /// Privacy note in the weather dialog. 'Open-Meteo' is the name of a weather service, keep it. Keep the blank line (\n\n) between the two sentences.
  ///
  /// In en, this message translates to:
  /// **'To show the current temperature, your location is sent anonymously to Open-Meteo.\n\nThis data is used only for weather updates and is never tracked or sold.'**
  String get weatherDialogBody;

  /// Dialog button that turns the weather widget on and asks for location permission. Max ~12 chars.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get weatherDialogEnable;

  /// Snackbar after the user denied location access in the weather dialog. One line, max ~60 chars.
  ///
  /// In en, this message translates to:
  /// **'Location permission is required for weather updates'**
  String get weatherPermissionRequired;

  /// Short toast when location access was permanently denied; the app then opens its Android app settings. Max ~60 chars.
  ///
  /// In en, this message translates to:
  /// **'Location permission needed — opening app settings'**
  String get weatherPermissionOpenSettings;

  /// Large title of the page listing every gesture and what it does. Max ~16 chars.
  ///
  /// In en, this message translates to:
  /// **'Cheat Sheet'**
  String get cheatSheetTitle;

  /// Small gray section header in the cheat sheet: the basic gestures. Max ~20 chars.
  ///
  /// In en, this message translates to:
  /// **'Core'**
  String get cheatSectionCore;

  /// Small gray section header in the cheat sheet: swipe gestures on the home screen. Max ~20 chars.
  ///
  /// In en, this message translates to:
  /// **'Navigation'**
  String get cheatSectionNavigation;

  /// Small gray section header in the cheat sheet: gestures on the top-row widgets (clock, calendar, temperature). Max ~20 chars.
  ///
  /// In en, this message translates to:
  /// **'Widgets'**
  String get cheatSectionWidgets;

  /// Cheat sheet, left column (the gesture): tapping an app name. Must name what is touched (app, clock, empty space…), never just the gesture. Short, max ~22 chars; it may wrap to two lines.
  ///
  /// In en, this message translates to:
  /// **'Tap app'**
  String get cheatTapApp;

  /// Cheat sheet, right column (what happens): the app opens. Max ~22 chars.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get cheatOpen;

  /// Cheat sheet, left column: long-pressing a shortcut slot. Must name what is touched (app, clock, empty space…), never just the gesture. Short, max ~22 chars; it may wrap to two lines.
  ///
  /// In en, this message translates to:
  /// **'Hold app'**
  String get cheatHoldApp;

  /// Cheat sheet, right column: choose which app sits in that shortcut slot. Max ~22 chars.
  ///
  /// In en, this message translates to:
  /// **'Set app'**
  String get cheatSetApp;

  /// Cheat sheet, left column: long-pressing empty space on the home screen (opens settings). Must name what is touched (app, clock, empty space…), never just the gesture. Short, max ~22 chars; it may wrap to two lines.
  ///
  /// In en, this message translates to:
  /// **'Hold anywhere'**
  String get cheatHoldAnywhere;

  /// Cheat sheet, left column: double-tapping the screen. Short, max ~22 chars; it may wrap to two lines.
  ///
  /// In en, this message translates to:
  /// **'Double tap'**
  String get cheatDoubleTap;

  /// Cheat sheet, right column: switch between the dark and the light theme. Max ~22 chars.
  ///
  /// In en, this message translates to:
  /// **'Toggle theme'**
  String get cheatToggleTheme;

  /// Cheat sheet, left column: swiping up on the home screen (opens app search). Short, max ~22 chars; it may wrap to two lines.
  ///
  /// In en, this message translates to:
  /// **'Swipe up'**
  String get cheatSwipeUp;

  /// Cheat sheet result and onboarding step title: the app search where you type to find any app. Max ~16 chars.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get cheatSearch;

  /// Cheat sheet, left column: swiping down on the home screen (shows the Mars apps). Short, max ~22 chars; it may wrap to two lines.
  ///
  /// In en, this message translates to:
  /// **'Swipe down'**
  String get cheatSwipeDown;

  /// Cheat sheet, right column: the first/second app the user assigned to a swipe gesture. Max ~22 chars.
  ///
  /// In en, this message translates to:
  /// **'Quick app {number}'**
  String cheatQuickApp(int number);

  /// Cheat sheet, left column: tapping a top-row widget (clock, battery, weather, calendar). Must name what is touched (app, clock, empty space…), never just the gesture. Short, max ~22 chars; it may wrap to two lines.
  ///
  /// In en, this message translates to:
  /// **'Tap widget'**
  String get cheatTapWidget;

  /// Cheat sheet, right column: opens the app the user linked to that widget. Max ~22 chars.
  ///
  /// In en, this message translates to:
  /// **'Open linked app'**
  String get cheatOpenLinkedApp;

  /// Cheat sheet, left column: long-pressing the clock. Must name what is touched (app, clock, empty space…), never just the gesture. Short, max ~22 chars; it may wrap to two lines.
  ///
  /// In en, this message translates to:
  /// **'Hold clock'**
  String get cheatHoldClock;

  /// Cheat sheet, right column: opens a time picker that sets a new alarm. Max ~22 chars.
  ///
  /// In en, this message translates to:
  /// **'Alarm maker'**
  String get cheatAlarmMaker;

  /// Cheat sheet, left column: long-pressing the next-calendar-event widget. Must name what is touched (app, clock, empty space…), never just the gesture. Short, max ~22 chars; it may wrap to two lines.
  ///
  /// In en, this message translates to:
  /// **'Hold event'**
  String get cheatHoldEvent;

  /// Cheat sheet, right column: opens the simple to-do list. Max ~22 chars.
  ///
  /// In en, this message translates to:
  /// **'Todo list'**
  String get cheatTodoList;

  /// Cheat sheet, left column: long-pressing the temperature widget. Short form of 'temperature'. Must name what is touched (app, clock, empty space…), never just the gesture. Short, max ~22 chars; it may wrap to two lines.
  ///
  /// In en, this message translates to:
  /// **'Hold temp'**
  String get cheatHoldTemp;

  /// Cheat sheet, right column: briefly shows today's sunrise and sunset times and the UV index. Keep 'UV'. Max ~22 chars.
  ///
  /// In en, this message translates to:
  /// **'Sunrise/sunset, UV'**
  String get cheatSunUv;

  /// First-run intro, step 1 title. 'Mars' is the brand name. Max ~24 chars.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Mars'**
  String get onboardingWelcomeTitle;

  /// First-run intro, step 1 text. Dry, calm understatement: the home screen is deliberately almost empty, and that emptiness is the whole idea. Not a joke, not a slogan.
  ///
  /// In en, this message translates to:
  /// **'Not much here. That\'s the point.'**
  String get onboardingWelcomeBody;

  /// First-run intro, step 2 title, pointing at the list of app shortcut slots. Max ~24 chars.
  ///
  /// In en, this message translates to:
  /// **'Your shortcuts'**
  String get onboardingShortcutsTitle;

  /// First-run intro, step 2 text. The part in [square brackets] is shown in red: it must be the gesture, and the brackets must stay (exactly one pair).
  ///
  /// In en, this message translates to:
  /// **'[Hold a slot] to set an app. Tap it to open.'**
  String get onboardingShortcutsBody;

  /// First-run intro, step 3 text (title is 'Search'). The part in [square brackets] is shown in red: it must be the gesture, keep exactly one pair of brackets.
  ///
  /// In en, this message translates to:
  /// **'[Swipe up] to find any other app.'**
  String get onboardingSearchBody;

  /// First-run intro, step 4 text (title is 'Settings'): long-press any empty spot to open settings and customize the launcher. The part in [square brackets] is shown in red, keep exactly one pair.
  ///
  /// In en, this message translates to:
  /// **'[Hold anywhere on empty space] to make Mars yours.'**
  String get onboardingSettingsBody;

  /// First-run intro, last step title: everything else is for you to discover. Max ~24 chars.
  ///
  /// In en, this message translates to:
  /// **'The rest is yours'**
  String get onboardingRestTitle;

  /// First-run intro, last step text. [cheat sheet] is shown in red and refers to the 'Cheat sheet' row in settings; keep exactly one pair of brackets and use the same word as that row.
  ///
  /// In en, this message translates to:
  /// **'Widgets, themes, gestures. Discover them as you go, or peek at the [cheat sheet] in settings.'**
  String get onboardingRestBody;

  /// Small button top right: end the first-run intro. Max ~12 chars.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// Small button bottom left: previous intro step. Max ~12 chars.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get onboardingBack;

  /// Small button bottom right: next intro step. Max ~12 chars.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// Entry in the menu shown when long-pressing an app in search: give the app a custom name. Max ~22 chars.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get appMenuRename;

  /// App menu entry: hide this app from the search list. Max ~22 chars.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get appMenuHide;

  /// App menu entry: open Android's app info page for this app. Max ~22 chars.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get appMenuInfo;

  /// App menu entry (shown in red): uninstall this app. Max ~22 chars.
  ///
  /// In en, this message translates to:
  /// **'Uninstall'**
  String get appMenuUninstall;

  /// Short toast after renaming an app. Use your language's normal quotation marks.
  ///
  /// In en, this message translates to:
  /// **'Renamed \"{oldName}\" to \"{newName}\".'**
  String toastRenamed(String oldName, String newName);

  /// Short toast after an app got its original name back. Use your language's normal quotation marks.
  ///
  /// In en, this message translates to:
  /// **'Reset name to \"{name}\"'**
  String toastNameReset(String name);

  /// Short toast after hiding an app from the search list. It can be found again under Settings → Hidden apps.
  ///
  /// In en, this message translates to:
  /// **'{appName} is now hidden!'**
  String toastAppHidden(String appName);

  /// Title of the dialog for giving an app a custom name. Use your language's normal quotation marks.
  ///
  /// In en, this message translates to:
  /// **'Rename \"{appName}\"'**
  String renameDialogTitle(String appName);

  /// Gray placeholder inside the empty name field of the rename dialog. Max ~24 chars.
  ///
  /// In en, this message translates to:
  /// **'Enter new name'**
  String get renameHint;

  /// Error under the name field when the user tries to save an empty name. Max ~40 chars.
  ///
  /// In en, this message translates to:
  /// **'Name can\'t be empty.'**
  String get renameErrorEmpty;

  /// Rename dialog button: save the new name. Max ~12 chars.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get renameChange;

  /// Large title of the simple to-do list page. Max ~16 chars.
  ///
  /// In en, this message translates to:
  /// **'To-Dos'**
  String get todoTitle;

  /// Small lowercase text button next to the to-do title that deletes every to-do. Max ~16 chars.
  ///
  /// In en, this message translates to:
  /// **'clear all'**
  String get todoClearAll;

  /// Gray placeholder in the field for typing a new to-do. Max ~20 chars.
  ///
  /// In en, this message translates to:
  /// **'Enter todo'**
  String get todoHint;

  /// Shown lowercase in the top row of the home screen when there is no calendar event left today. Very little space: max ~14 chars.
  ///
  /// In en, this message translates to:
  /// **'no events'**
  String get calendarNoEvents;

  /// Small heading of the time picker that opens when long-pressing the clock; picking a time sets an alarm. Max ~28 chars.
  ///
  /// In en, this message translates to:
  /// **'Create a new alarm'**
  String get alarmDialogTitle;

  /// Lowercase text button at the end of the Mars apps list: add any app by its package name. Keep the leading '+ '. Max ~18 chars.
  ///
  /// In en, this message translates to:
  /// **'+ add app'**
  String get marsAppsAdd;

  /// Dialog title: add an app by typing its Android package name (like com.example.app). Max ~30 chars.
  ///
  /// In en, this message translates to:
  /// **'Add by package name'**
  String get marsAppsAddTitle;

  /// Dialog title asking whether to remove an app from the Mars apps list (the app itself is not uninstalled). Use your language's normal quotation marks.
  ///
  /// In en, this message translates to:
  /// **'Remove \"{name}\"?'**
  String marsAppsRemoveTitle(String name);

  /// Dialog button: remove the app from the list. Max ~12 chars.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// Dialog button: add the app to the list. Max ~12 chars.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// Error under the package name field. Max ~40 chars.
  ///
  /// In en, this message translates to:
  /// **'Not a valid package name.'**
  String get marsAppsInvalidPackage;

  /// Error under the package name field when that app is already listed. Max ~40 chars.
  ///
  /// In en, this message translates to:
  /// **'Already in the list.'**
  String get marsAppsAlreadyListed;

  /// Small gray lowercase hint under a Mars app that is not installed; tapping opens its Google Play page. Keep the arrow ↗. Use the store's local name only if it is really called differently in your language. Max ~18 chars.
  ///
  /// In en, this message translates to:
  /// **'play store ↗'**
  String get marsAppsPlayStore;

  /// About page, paragraph 1: the developer's personal story, first person, warm and plain. 'Digital Minimalism' is a book title by Cal Newport: use its published title in your language if there is one, else keep it in English. A 'dumb phone' is a simple phone without apps.
  ///
  /// In en, this message translates to:
  /// **'A few years ago, I read Cal Newport\'s Digital Minimalism and started thinking about how a smartphone could feel calmer and more intentional. I couldn\'t switch to a dumb phone, but I wanted mine to feel that way, so I built the launcher I was missing.'**
  String get aboutStory1;

  /// About page, paragraph 2 of the developer's personal story, first person.
  ///
  /// In en, this message translates to:
  /// **'I\'ve used it every day since then, gradually adapting it to fit my real life. Over time, it evolved into a fast and focused home screen, with small, thoughtful tools and gesture-based interactions that stay out of the way. The goal was never to add more, but to make using my phone feel simpler.'**
  String get aboutStory2;

  /// About page, paragraph 3 of the developer's personal story. Keep the ':)' at the end.
  ///
  /// In en, this message translates to:
  /// **'What started as a personal tool became the phone experience I wanted to share with others. Perhaps it can make your phone feel a little calmer and more intentional too. :)'**
  String get aboutStory3;

  /// Small credit line on the About page. {source} becomes the link 'open-meteo', {license} becomes the link with the word from aboutLicense. Keep both placeholders and the parentheses.
  ///
  /// In en, this message translates to:
  /// **'Weather data by {source} ({license}).'**
  String aboutWeatherAttribution(String source, String license);

  /// Lowercase link text in the weather credit line, opens the open-meteo software license. Max ~16 chars.
  ///
  /// In en, this message translates to:
  /// **'license'**
  String get aboutLicense;

  /// About page, the shared paragraph about the Mars app family. 'Mars — Minimalist And Really Simple' explains the brand acronym: keep that part in English exactly. Translate the rest. 'work for you, not on you' is a deliberate contrast: apps that serve you vs. apps that manipulate you.
  ///
  /// In en, this message translates to:
  /// **'Mars — Minimalist And Really Simple. A growing family of small, calm tools built around one idea: solve one problem well, and never fight for your attention. No ads, no tracking, nothing built to keep you hooked. Made by one person, out of conviction — tools that work for you, not on you.'**
  String get aboutMars;

  /// About page link: opens the developer's page on Google Play. Max ~26 chars.
  ///
  /// In en, this message translates to:
  /// **'More Mars apps'**
  String get aboutMoreApps;

  /// About page link: write an email to the developer. Max ~26 chars.
  ///
  /// In en, this message translates to:
  /// **'Get in touch'**
  String get aboutGetInTouch;

  /// About page link: opens the Google Play page to leave a rating. 'Mars Launcher' is the app name, keep it. Max ~30 chars.
  ///
  /// In en, this message translates to:
  /// **'Rate Mars Launcher'**
  String get aboutRate;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'cs',
        'da',
        'de',
        'el',
        'en',
        'es',
        'fi',
        'fr',
        'hi',
        'hu',
        'id',
        'it',
        'ja',
        'ko',
        'nb',
        'nl',
        'pl',
        'pt',
        'ro',
        'ru',
        'sv',
        'th',
        'tr',
        'uk',
        'vi',
        'zh'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'cs':
      return AppLocalizationsCs();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fi':
      return AppLocalizationsFi();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'hu':
      return AppLocalizationsHu();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'nb':
      return AppLocalizationsNb();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'sv':
      return AppLocalizationsSv();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
