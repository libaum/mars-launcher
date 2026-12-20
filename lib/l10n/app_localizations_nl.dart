// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get settingsTitle => 'Instellingen';

  @override
  String get settingsCheatSheet => 'Gebarenoverzicht';

  @override
  String get settingsSetDefaultLauncher => 'Standaard startscherm-app';

  @override
  String get settingsSectionAppShortcuts => 'Apps';

  @override
  String get settingsAppNumber => 'Aantal apps';

  @override
  String get settingsSwipeLeft => 'Naar links vegen';

  @override
  String get settingsSwipeRight => 'Naar rechts vegen';

  @override
  String get settingsClock => 'Klok';

  @override
  String get settingsWeather => 'Weer';

  @override
  String get settingsBattery => 'Batterij';

  @override
  String get settingsCalendar => 'Agenda';

  @override
  String get settingsSectionAppearance => 'Uiterlijk';

  @override
  String get settingsFontSize => 'Lettergrootte';

  @override
  String get fontSizeSmall => 'S';

  @override
  String get fontSizeMedium => 'M';

  @override
  String get fontSizeLarge => 'L';

  @override
  String get settingsBackgroundColor => 'Achtergrondkleur';

  @override
  String get settingsSearchColor => 'Kleur van zoektekst';

  @override
  String get settingsSectionOther => 'Overig';

  @override
  String get settingsKeyboardOnSearch => 'Toetsenbord bij zoeken';

  @override
  String get settingsHiddenApps => 'Verborgen apps';

  @override
  String get settingsMarsApps => 'Mars-apps';

  @override
  String get settingsAbout => 'Over';

  @override
  String get notSet => 'Niet ingesteld';

  @override
  String get cancel => 'Annuleren';

  @override
  String get done => 'Gereed';

  @override
  String get reset => 'Herstellen';

  @override
  String get weatherDialogTitle => 'Weer inschakelen?';

  @override
  String get weatherDialogBody =>
      'Om de huidige temperatuur te tonen, wordt je locatie anoniem naar Open-Meteo gestuurd.\n\nDeze gegevens worden alleen gebruikt voor weerupdates en worden nooit bijgehouden of verkocht.';

  @override
  String get weatherDialogEnable => 'Inschakelen';

  @override
  String get weatherPermissionRequired =>
      'Locatietoegang is nodig voor weerupdates';

  @override
  String get weatherPermissionOpenSettings =>
      'Locatietoegang nodig — app-instellingen openen';

  @override
  String get cheatSheetTitle => 'Gebarenoverzicht';

  @override
  String get cheatSectionCore => 'Basis';

  @override
  String get cheatSectionNavigation => 'Navigatie';

  @override
  String get cheatSectionWidgets => 'Widgets';

  @override
  String get cheatTapApp => 'Op app tikken';

  @override
  String get cheatOpen => 'Openen';

  @override
  String get cheatHoldApp => 'App lang indrukken';

  @override
  String get cheatSetApp => 'App kiezen';

  @override
  String get cheatHoldAnywhere => 'Lege plek lang indrukken';

  @override
  String get cheatDoubleTap => 'Dubbel tikken';

  @override
  String get cheatToggleTheme => 'Thema wisselen';

  @override
  String get cheatSwipeUp => 'Omhoog vegen';

  @override
  String get cheatSearch => 'Apps zoeken';

  @override
  String get cheatSwipeDown => 'Omlaag vegen';

  @override
  String cheatQuickApp(int number) {
    return 'Snelle app $number';
  }

  @override
  String get cheatTapWidget => 'Op widget tikken';

  @override
  String get cheatOpenLinkedApp => 'Gekoppelde app openen';

  @override
  String get cheatHoldClock => 'Klok lang indrukken';

  @override
  String get cheatAlarmMaker => 'Wekker instellen';

  @override
  String get cheatHoldEvent => 'Afspraak lang indrukken';

  @override
  String get cheatTodoList => 'Takenlijst';

  @override
  String get cheatHoldTemp => 'Temp. lang indrukken';

  @override
  String get cheatSunUv => 'Zonsop-/ondergang, UV';

  @override
  String get onboardingWelcomeTitle => 'Welkom bij Mars';

  @override
  String get onboardingWelcomeBody =>
      'Niet veel te zien. Dat is precies de bedoeling.';

  @override
  String get onboardingShortcutsTitle => 'Je apps';

  @override
  String get onboardingShortcutsBody =>
      '[Druk lang op een plek] om een app te kiezen. Tik erop om de app te openen.';

  @override
  String get onboardingSearchBody => '[Veeg omhoog] om andere apps te zoeken.';

  @override
  String get onboardingSettingsBody =>
      '[Druk lang op een lege plek] om Mars naar wens in te stellen.';

  @override
  String get onboardingRestTitle => 'De rest ontdek je zelf';

  @override
  String get onboardingRestBody =>
      'Widgets, thema’s en gebaren. Ontdek ze gaandeweg, of bekijk het [gebarenoverzicht] in Instellingen.';

  @override
  String get onboardingSkip => 'Overslaan';

  @override
  String get onboardingBack => 'Terug';

  @override
  String get onboardingNext => 'Volgende';

  @override
  String get appMenuRename => 'Naam wijzigen';

  @override
  String get appMenuHide => 'Verbergen';

  @override
  String get appMenuInfo => 'App-info';

  @override
  String get appMenuUninstall => 'Verwijderen';

  @override
  String toastRenamed(String oldName, String newName) {
    return '„$oldName“ heet nu „$newName“.';
  }

  @override
  String toastNameReset(String name) {
    return 'Naam hersteld naar „$name“';
  }

  @override
  String toastAppHidden(String appName) {
    return '$appName is nu verborgen.';
  }

  @override
  String renameDialogTitle(String appName) {
    return 'Naam wijzigen: „$appName“';
  }

  @override
  String get renameHint => 'Nieuwe naam invoeren';

  @override
  String get renameErrorEmpty => 'De naam mag niet leeg zijn.';

  @override
  String get renameChange => 'Wijzigen';

  @override
  String get todoTitle => 'Takenlijst';

  @override
  String get todoClearAll => 'alles wissen';

  @override
  String get todoHint => 'Taak invoeren';

  @override
  String get calendarNoEvents => 'geen afspraken';

  @override
  String get alarmDialogTitle => 'Nieuwe wekker instellen';

  @override
  String get marsAppsAdd => '+ app toevoegen';

  @override
  String get marsAppsAddTitle => 'Toevoegen met pakketnaam';

  @override
  String marsAppsRemoveTitle(String name) {
    return '„$name“ verwijderen?';
  }

  @override
  String get remove => 'Verwijderen';

  @override
  String get add => 'Toevoegen';

  @override
  String get marsAppsInvalidPackage => 'Ongeldige pakketnaam.';

  @override
  String get marsAppsAlreadyListed => 'Staat al in de lijst.';

  @override
  String get marsAppsPlayStore => 'Google Play ↗';

  @override
  String get aboutStory1 =>
      'Een paar jaar geleden las ik „Digitaal minimalisme” van Cal Newport. Daardoor ging ik nadenken over hoe een smartphone rustiger en bewuster kon aanvoelen. Ik kon niet overstappen op een eenvoudige telefoon zonder apps, maar wilde dat gevoel wel. Daarom bouwde ik de launcher die ik zelf miste.';

  @override
  String get aboutStory2 =>
      'Sindsdien gebruik ik hem elke dag en pas ik hem geleidelijk aan mijn dagelijks leven aan. Zo groeide hij uit tot een snel, doelgericht startscherm met kleine, doordachte hulpmiddelen en gebaren die niet in de weg zitten. Het doel was nooit om meer toe te voegen, maar om het gebruik van mijn telefoon eenvoudiger te maken.';

  @override
  String get aboutStory3 =>
      'Wat begon als een hulpmiddel voor mezelf, werd iets dat ik met anderen wilde delen. Misschien voelt het gebruik van je telefoon daardoor ook wat rustiger en bewuster. :)';

  @override
  String aboutWeatherAttribution(String source, String license) {
    return 'Weergegevens van $source ($license).';
  }

  @override
  String get aboutLicense => 'licentie';

  @override
  String get aboutMars =>
      'Mars — Minimalist And Really Simple. Een groeiende familie van kleine, rustige hulpmiddelen rond één idee: één probleem goed oplossen en nooit om aandacht vragen. Geen advertenties, geen tracking en niets dat je aan je telefoon gekluisterd houdt. Gemaakt door één persoon, uit overtuiging: hulpmiddelen die voor jou werken, niet op je inspelen.';

  @override
  String get aboutMoreApps => 'Meer Mars-apps';

  @override
  String get aboutGetInTouch => 'Contact opnemen';

  @override
  String get aboutRate => 'Mars Launcher beoordelen';
}
