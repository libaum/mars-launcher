/// Fixed, untranslated values. Every user-facing text lives in
/// `lib/l10n/app_en.arb` (see `context.l10n`); these are internal sentinels.
class Strings {
  /// Unused settings page `colors.dart` (not reachable from the UI).
  static const settingsColorsTitle = "Colors";
  static const settingsColorsSearchColor = "Search color";
  static const settingsColorsBackground = "Background color";

  /// Standard names
  static const appNameUninitialized = slotDefault;
  static const packageNameClockUninitialized = "uninitialized clock app";
  static const packageNameBatteryUninitialized = "uninitialized battery app";
  static const packageNameCalendarUninitialized = "uninitialized calendar app";
  static const packageNameWeatherUninitialized = "uninitialized weather app";
  static const packageNameSwipeLeftUninitialized = "uninitialized swipe left app";
  static const packageNameSwipeRightUninitialized = "uninitialized swipe right app";

  /// What [CalenderManager] reports when no event is left today; `EventView`
  /// shows the translated `calendarNoEvents` instead.
  static const textCalendarEmpty = "no events";

  /// Default slots
  static const slotDefault = ' + ';
}

/// Shared preferences keys
class Keys {
  static const weatherEnabled = "weatherEnabled";
  static const clockEnabled = "clockEnabled";
  static const batteryEnabled = "batteryEnabled";
  static const calendarEnabled = "calendarEnabled";
  static const numOfShortcutItems = "numOfShortcutItems";
  static const shortcutMode = "shortcutMode";
  static const isFirstStartup = "isFirstStartup";
  static const todoList = "todoList";
  static const hiddenApps = "hiddenApps";
  static const enabledMarsApps = "enabledMarsApps";
  static const marsAppsUnlocked = "marsAppsUnlocked";
  static const customMarsApps = "customMarsApps";
  static const renamedApps = 'renamedApps';
  static const appsAreSaved = "appsAreSaved";
  static const typeAppClock = "clockApp";
  static const typeAppBattery = "batteryApp";
  static const typeAppCalendar = "calendarApp";
  static const typeAppWeather = "weatherApp";
  static const typeAppSwipeLeft = "swipeLeftApp";
  static const typeAppSwipeRight = "swipeRightApp";
  static const themeMode = "themeMode";
  static const lightBackground = "light_background";
  static const lightSearchColor = "light_search_color";
  static const darkSearchColor = "dark_search_color";
  static const darkBackground = "dark_background";
  static const weatherActivatedAtLeastOnce = "weatherActivatedAtLeastOnce";
  static const keyboardAutofocusEnabled = "keyboard_autofocus_enabled";
  static const fontScaleLevel = "fontScaleLevel";
  static const onboardingCompleted = "onboardingCompleted";
  static const installedMarsApps = "installedMarsApps";
  static const cachedApps = "cachedApps";
  static const statusBarFullyHidden = "statusBarFullyHidden";
  static const temperatureCelsius = "temperatureCelsius";
  static const temperatureUpdatedAt = "temperatureUpdatedAt";
  static const temperatureLat = "temperatureLat";
  static const temperatureLon = "temperatureLon";
  static const sunriseSunsetText = "sunriseSunsetText";
  static const sunriseSunsetUpdatedAt = "sunriseSunsetUpdatedAt";
  static const uvIndexHourly = "uvIndexHourly";
}

class JsonKeys {
  static const packageName = "packageName";
  static const appName = "appName";
  static const systemApp = "systemApp";
  static const displayName = "appDisplayName";
  static const appIsHidden = "appIsHidden";
}

