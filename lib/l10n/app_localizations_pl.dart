// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get settingsTitle => 'Ustawienia';

  @override
  String get settingsCheatSheet => 'Lista gestów';

  @override
  String get settingsSetDefaultLauncher => 'Ustaw domyślny launcher';

  @override
  String get settingsSectionAppShortcuts => 'Skróty do aplikacji';

  @override
  String get settingsAppNumber => 'Liczba skrótów';

  @override
  String get settingsSwipeLeft => 'Przesuń w lewo';

  @override
  String get settingsSwipeRight => 'Przesuń w prawo';

  @override
  String get settingsClock => 'Zegar';

  @override
  String get settingsWeather => 'Pogoda';

  @override
  String get settingsBattery => 'Bateria';

  @override
  String get settingsCalendar => 'Kalendarz';

  @override
  String get settingsSectionAppearance => 'Wygląd';

  @override
  String get settingsFontSize => 'Rozmiar czcionki';

  @override
  String get fontSizeSmall => 'S';

  @override
  String get fontSizeMedium => 'M';

  @override
  String get fontSizeLarge => 'L';

  @override
  String get settingsBackgroundColor => 'Kolor tła';

  @override
  String get settingsSearchColor => 'Kolor tekstu wyszukiwania';

  @override
  String get settingsSectionOther => 'Inne';

  @override
  String get settingsKeyboardOnSearch => 'Klawiatura wyszukiwania';

  @override
  String get settingsHiddenApps => 'Ukryte aplikacje';

  @override
  String get settingsMarsApps => 'Aplikacje Mars';

  @override
  String get settingsAbout => 'O aplikacji';

  @override
  String get notSet => 'Nie wybrano';

  @override
  String get cancel => 'Anuluj';

  @override
  String get done => 'Gotowe';

  @override
  String get reset => 'Przywróć';

  @override
  String get weatherDialogTitle => 'Włączyć pogodę?';

  @override
  String get weatherDialogBody =>
      'Aby pokazać aktualną temperaturę, aplikacja anonimowo przesyła twoją lokalizację do Open-Meteo.\n\nTe dane służą tylko do aktualizacji pogody. Nie są wykorzystywane do śledzenia ani sprzedawane.';

  @override
  String get weatherDialogEnable => 'Włącz';

  @override
  String get weatherPermissionRequired =>
      'Do aktualizacji pogody potrzebny jest dostęp do lokalizacji';

  @override
  String get weatherPermissionOpenSettings =>
      'Brak dostępu do lokalizacji — otwieranie ustawień aplikacji';

  @override
  String get cheatSheetTitle => 'Lista gestów';

  @override
  String get cheatSectionCore => 'Podstawy';

  @override
  String get cheatSectionNavigation => 'Nawigacja';

  @override
  String get cheatSectionWidgets => 'Widżety';

  @override
  String get cheatTapApp => 'Dotknij aplikacji';

  @override
  String get cheatOpen => 'Otwórz';

  @override
  String get cheatHoldApp => 'Przytrzymaj aplikację';

  @override
  String get cheatSetApp => 'Wybierz aplikację';

  @override
  String get cheatHoldAnywhere => 'Przytrzymaj tło';

  @override
  String get cheatDoubleTap => 'Dotknij dwukrotnie';

  @override
  String get cheatToggleTheme => 'Przełącz motyw';

  @override
  String get cheatSwipeUp => 'Przesuń w górę';

  @override
  String get cheatSearch => 'Wyszukiwanie';

  @override
  String get cheatSwipeDown => 'Przesuń w dół';

  @override
  String cheatQuickApp(int number) {
    return 'Szybki skrót $number';
  }

  @override
  String get cheatTapWidget => 'Dotknij widżetu';

  @override
  String get cheatOpenLinkedApp => 'Otwórz aplikację';

  @override
  String get cheatHoldClock => 'Przytrzymaj zegar';

  @override
  String get cheatAlarmMaker => 'Ustaw alarm';

  @override
  String get cheatHoldEvent => 'Przytrzymaj wydarzenie';

  @override
  String get cheatTodoList => 'Lista zadań';

  @override
  String get cheatHoldTemp => 'Przytrzymaj temp.';

  @override
  String get cheatSunUv => 'Wschód/zachód, UV';

  @override
  String get onboardingWelcomeTitle => 'Witaj w aplikacji Mars';

  @override
  String get onboardingWelcomeBody => 'Niewiele tu jest. O to chodzi.';

  @override
  String get onboardingShortcutsTitle => 'Twoje skróty';

  @override
  String get onboardingShortcutsBody =>
      '[Przytrzymaj miejsce] i wybierz aplikację. Dotknij, by ją otworzyć.';

  @override
  String get onboardingSearchBody =>
      '[Przesuń w górę], by znaleźć inną aplikację.';

  @override
  String get onboardingSettingsBody =>
      '[Przytrzymaj puste miejsce], by dostosować Mars do siebie.';

  @override
  String get onboardingRestTitle => 'Resztę odkryjesz';

  @override
  String get onboardingRestBody =>
      'Widżety, motywy, gesty. Odkrywaj je po drodze lub zajrzyj do ustawień i otwórz [Lista gestów].';

  @override
  String get onboardingSkip => 'Pomiń';

  @override
  String get onboardingBack => 'Wstecz';

  @override
  String get onboardingNext => 'Dalej';

  @override
  String get appMenuRename => 'Zmień nazwę';

  @override
  String get appMenuHide => 'Ukryj';

  @override
  String get appMenuInfo => 'Informacje o aplikacji';

  @override
  String get appMenuUninstall => 'Odinstaluj';

  @override
  String toastRenamed(String oldName, String newName) {
    return 'Zmieniono nazwę „$oldName” na „$newName”.';
  }

  @override
  String toastNameReset(String name) {
    return 'Przywrócono nazwę „$name”';
  }

  @override
  String toastAppHidden(String appName) {
    return 'Ukryto: $appName';
  }

  @override
  String renameDialogTitle(String appName) {
    return 'Zmień nazwę „$appName”';
  }

  @override
  String get renameHint => 'Wpisz nową nazwę';

  @override
  String get renameErrorEmpty => 'Nazwa nie może być pusta.';

  @override
  String get renameChange => 'Zmień';

  @override
  String get todoTitle => 'Lista zadań';

  @override
  String get todoClearAll => 'usuń wszystko';

  @override
  String get todoHint => 'Wpisz zadanie';

  @override
  String get calendarNoEvents => 'brak wydarzeń';

  @override
  String get alarmDialogTitle => 'Ustaw nowy alarm';

  @override
  String get marsAppsAdd => '+ dodaj aplikację';

  @override
  String get marsAppsAddTitle => 'Dodaj po nazwie pakietu';

  @override
  String marsAppsRemoveTitle(String name) {
    return 'Usunąć „$name” z listy?';
  }

  @override
  String get remove => 'Usuń';

  @override
  String get add => 'Dodaj';

  @override
  String get marsAppsInvalidPackage => 'Nieprawidłowa nazwa pakietu.';

  @override
  String get marsAppsAlreadyListed => 'Ta aplikacja jest już na liście.';

  @override
  String get marsAppsPlayStore => 'Google Play ↗';

  @override
  String get aboutStory1 =>
      'Kilka lat temu przeczytałem „Cyfrowy minimalizm” Cala Newporta i zacząłem się zastanawiać, jak korzystać ze smartfona spokojniej i bardziej świadomie. Nie mogłem przesiąść się na prosty telefon bez aplikacji, ale chciałem, żeby korzystanie z mojego telefonu dawało podobne poczucie. Stworzyłem więc launcher, którego mi brakowało.';

  @override
  String get aboutStory2 =>
      'Od tamtej pory używam go codziennie i stopniowo dopasowuję do swoich potrzeb. Z czasem stał się szybkim ekranem głównym bez rozpraszaczy, z drobnymi, przemyślanymi narzędziami i obsługą gestami, która nie przeszkadza w korzystaniu z telefonu. Nigdy nie chodziło o dodawanie kolejnych funkcji, tylko o to, by telefon był prostszy w użyciu.';

  @override
  String get aboutStory3 =>
      'Zaczęło się od narzędzia dla siebie. Z czasem odkryłem sposób korzystania z telefonu, którym chciałem podzielić się z innymi. Może i tobie pomoże korzystać z niego trochę spokojniej i bardziej świadomie. :)';

  @override
  String aboutWeatherAttribution(String source, String license) {
    return 'Dane pogodowe: $source ($license).';
  }

  @override
  String get aboutLicense => 'licencja';

  @override
  String get aboutMars =>
      'Mars — Minimalist And Really Simple. To rosnąca rodzina małych, spokojnych narzędzi, które łączy jedna zasada: dobrze rozwiązywać jeden problem i nie walczyć o twoją uwagę. Bez reklam, bez śledzenia, bez niczego, co ma cię wciągać. Tworzone przez jedną osobę, z przekonania — narzędzia, które ci służą, zamiast tobą sterować.';

  @override
  String get aboutMoreApps => 'Więcej aplikacji Mars';

  @override
  String get aboutGetInTouch => 'Napisz do mnie';

  @override
  String get aboutRate => 'Oceń Mars Launcher';
}
