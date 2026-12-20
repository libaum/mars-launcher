// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsCheatSheet => 'Cheat sheet';

  @override
  String get settingsSetDefaultLauncher => 'Set default launcher';

  @override
  String get settingsSectionAppShortcuts => 'App shortcuts';

  @override
  String get settingsAppNumber => 'App number';

  @override
  String get settingsSwipeLeft => 'Swipe left';

  @override
  String get settingsSwipeRight => 'Swipe right';

  @override
  String get settingsClock => 'Clock';

  @override
  String get settingsWeather => 'Weather';

  @override
  String get settingsBattery => 'Battery';

  @override
  String get settingsCalendar => 'Calendar';

  @override
  String get settingsSectionAppearance => 'Appearance';

  @override
  String get settingsFontSize => 'Font size';

  @override
  String get fontSizeSmall => 'S';

  @override
  String get fontSizeMedium => 'M';

  @override
  String get fontSizeLarge => 'L';

  @override
  String get settingsBackgroundColor => 'Background color';

  @override
  String get settingsSearchColor => 'Search color';

  @override
  String get settingsSectionOther => 'Other';

  @override
  String get settingsKeyboardOnSearch => 'Keyboard on search';

  @override
  String get settingsHiddenApps => 'Hidden apps';

  @override
  String get settingsMarsApps => 'Mars apps';

  @override
  String get settingsAbout => 'About';

  @override
  String get notSet => 'Not set';

  @override
  String get cancel => 'Cancel';

  @override
  String get done => 'Done';

  @override
  String get reset => 'Reset';

  @override
  String get weatherDialogTitle => 'Enable Weather?';

  @override
  String get weatherDialogBody =>
      'To show the current temperature, your location is sent anonymously to Open-Meteo.\n\nThis data is used only for weather updates and is never tracked or sold.';

  @override
  String get weatherDialogEnable => 'Enable';

  @override
  String get weatherPermissionRequired =>
      'Location permission is required for weather updates';

  @override
  String get weatherPermissionOpenSettings =>
      'Location permission needed — opening app settings';

  @override
  String get cheatSheetTitle => 'Cheat Sheet';

  @override
  String get cheatSectionCore => 'Core';

  @override
  String get cheatSectionNavigation => 'Navigation';

  @override
  String get cheatSectionWidgets => 'Widgets';

  @override
  String get cheatTapApp => 'Tap app';

  @override
  String get cheatOpen => 'Open';

  @override
  String get cheatHoldApp => 'Hold app';

  @override
  String get cheatSetApp => 'Set app';

  @override
  String get cheatHoldAnywhere => 'Hold anywhere';

  @override
  String get cheatDoubleTap => 'Double tap';

  @override
  String get cheatToggleTheme => 'Toggle theme';

  @override
  String get cheatSwipeUp => 'Swipe up';

  @override
  String get cheatSearch => 'Search';

  @override
  String get cheatSwipeDown => 'Swipe down';

  @override
  String cheatQuickApp(int number) {
    return 'Quick app $number';
  }

  @override
  String get cheatTapWidget => 'Tap widget';

  @override
  String get cheatOpenLinkedApp => 'Open linked app';

  @override
  String get cheatHoldClock => 'Hold clock';

  @override
  String get cheatAlarmMaker => 'Alarm maker';

  @override
  String get cheatHoldEvent => 'Hold event';

  @override
  String get cheatTodoList => 'Todo list';

  @override
  String get cheatHoldTemp => 'Hold temp';

  @override
  String get cheatSunUv => 'Sunrise/sunset, UV';

  @override
  String get onboardingWelcomeTitle => 'Welcome to Mars';

  @override
  String get onboardingWelcomeBody => 'Not much here. That\'s the point.';

  @override
  String get onboardingShortcutsTitle => 'Your shortcuts';

  @override
  String get onboardingShortcutsBody =>
      '[Hold a slot] to set an app. Tap it to open.';

  @override
  String get onboardingSearchBody => '[Swipe up] to find any other app.';

  @override
  String get onboardingSettingsBody =>
      '[Hold anywhere on empty space] to make Mars yours.';

  @override
  String get onboardingRestTitle => 'The rest is yours';

  @override
  String get onboardingRestBody =>
      'Widgets, themes, gestures. Discover them as you go, or peek at the [cheat sheet] in settings.';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingBack => 'Back';

  @override
  String get onboardingNext => 'Next';

  @override
  String get appMenuRename => 'Rename';

  @override
  String get appMenuHide => 'Hide';

  @override
  String get appMenuInfo => 'Info';

  @override
  String get appMenuUninstall => 'Uninstall';

  @override
  String toastRenamed(String oldName, String newName) {
    return 'Renamed \"$oldName\" to \"$newName\".';
  }

  @override
  String toastNameReset(String name) {
    return 'Reset name to \"$name\"';
  }

  @override
  String toastAppHidden(String appName) {
    return '$appName is now hidden!';
  }

  @override
  String renameDialogTitle(String appName) {
    return 'Rename \"$appName\"';
  }

  @override
  String get renameHint => 'Enter new name';

  @override
  String get renameErrorEmpty => 'Name can\'t be empty.';

  @override
  String get renameChange => 'Change';

  @override
  String get todoTitle => 'To-Dos';

  @override
  String get todoClearAll => 'clear all';

  @override
  String get todoHint => 'Enter todo';

  @override
  String get calendarNoEvents => 'no events';

  @override
  String get alarmDialogTitle => 'Create a new alarm';

  @override
  String get marsAppsAdd => '+ add app';

  @override
  String get marsAppsAddTitle => 'Add by package name';

  @override
  String marsAppsRemoveTitle(String name) {
    return 'Remove \"$name\"?';
  }

  @override
  String get remove => 'Remove';

  @override
  String get add => 'Add';

  @override
  String get marsAppsInvalidPackage => 'Not a valid package name.';

  @override
  String get marsAppsAlreadyListed => 'Already in the list.';

  @override
  String get marsAppsPlayStore => 'play store ↗';

  @override
  String get aboutStory1 =>
      'A few years ago, I read Cal Newport\'s Digital Minimalism and started thinking about how a smartphone could feel calmer and more intentional. I couldn\'t switch to a dumb phone, but I wanted mine to feel that way, so I built the launcher I was missing.';

  @override
  String get aboutStory2 =>
      'I\'ve used it every day since then, gradually adapting it to fit my real life. Over time, it evolved into a fast and focused home screen, with small, thoughtful tools and gesture-based interactions that stay out of the way. The goal was never to add more, but to make using my phone feel simpler.';

  @override
  String get aboutStory3 =>
      'What started as a personal tool became the phone experience I wanted to share with others. Perhaps it can make your phone feel a little calmer and more intentional too. :)';

  @override
  String aboutWeatherAttribution(String source, String license) {
    return 'Weather data by $source ($license).';
  }

  @override
  String get aboutLicense => 'license';

  @override
  String get aboutMars =>
      'Mars — Minimalist And Really Simple. A growing family of small, calm tools built around one idea: solve one problem well, and never fight for your attention. No ads, no tracking, nothing built to keep you hooked. Made by one person, out of conviction — tools that work for you, not on you.';

  @override
  String get aboutMoreApps => 'More Mars apps';

  @override
  String get aboutGetInTouch => 'Get in touch';

  @override
  String get aboutRate => 'Rate Mars Launcher';
}
