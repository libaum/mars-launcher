// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get settingsTitle => 'Indstillinger';

  @override
  String get settingsCheatSheet => 'Oversigt over bevægelser';

  @override
  String get settingsSetDefaultLauncher => 'Standardapp til startskærmen';

  @override
  String get settingsSectionAppShortcuts => 'Appgenveje';

  @override
  String get settingsAppNumber => 'Antal appgenveje';

  @override
  String get settingsSwipeLeft => 'Stryg til venstre';

  @override
  String get settingsSwipeRight => 'Stryg til højre';

  @override
  String get settingsClock => 'Ur';

  @override
  String get settingsWeather => 'Vejr';

  @override
  String get settingsBattery => 'Batteri';

  @override
  String get settingsCalendar => 'Kalender';

  @override
  String get settingsSectionAppearance => 'Udseende';

  @override
  String get settingsFontSize => 'Skriftstørrelse';

  @override
  String get fontSizeSmall => 'S';

  @override
  String get fontSizeMedium => 'M';

  @override
  String get fontSizeLarge => 'L';

  @override
  String get settingsBackgroundColor => 'Baggrundsfarve';

  @override
  String get settingsSearchColor => 'Farve på søgetekst';

  @override
  String get settingsSectionOther => 'Andet';

  @override
  String get settingsKeyboardOnSearch => 'Tastatur ved appsøgning';

  @override
  String get settingsHiddenApps => 'Skjulte apps';

  @override
  String get settingsMarsApps => 'Mars-apps';

  @override
  String get settingsAbout => 'Om';

  @override
  String get notSet => 'Ikke valgt';

  @override
  String get cancel => 'Annuller';

  @override
  String get done => 'Færdig';

  @override
  String get reset => 'Nulstil';

  @override
  String get weatherDialogTitle => 'Slå vejr til?';

  @override
  String get weatherDialogBody =>
      'Din placering sendes anonymt til Open-Meteo for at vise den aktuelle temperatur.\n\nOplysningerne bruges kun til vejropdateringer og bliver aldrig sporet eller solgt.';

  @override
  String get weatherDialogEnable => 'Slå til';

  @override
  String get weatherPermissionRequired =>
      'Vejropdateringer kræver adgang til din placering';

  @override
  String get weatherPermissionOpenSettings =>
      'Placeringsadgang kræves – åbner appindstillinger';

  @override
  String get cheatSheetTitle => 'Oversigt over bevægelser';

  @override
  String get cheatSectionCore => 'Grundlæggende';

  @override
  String get cheatSectionNavigation => 'Navigation';

  @override
  String get cheatSectionWidgets => 'Widgets';

  @override
  String get cheatTapApp => 'Tryk på appen';

  @override
  String get cheatOpen => 'Åbn';

  @override
  String get cheatHoldApp => 'Hold fingeren på appen';

  @override
  String get cheatSetApp => 'Vælg app';

  @override
  String get cheatHoldAnywhere => 'Hold fingeren på tom plads';

  @override
  String get cheatDoubleTap => 'Dobbelttryk';

  @override
  String get cheatToggleTheme => 'Skift tema';

  @override
  String get cheatSwipeUp => 'Stryg op';

  @override
  String get cheatSearch => 'Appsøgning';

  @override
  String get cheatSwipeDown => 'Stryg ned';

  @override
  String cheatQuickApp(int number) {
    return 'Valgt app $number';
  }

  @override
  String get cheatTapWidget => 'Tryk på widget';

  @override
  String get cheatOpenLinkedApp => 'Åbn tilknyttet app';

  @override
  String get cheatHoldClock => 'Hold fingeren på uret';

  @override
  String get cheatAlarmMaker => 'Opret alarm';

  @override
  String get cheatHoldEvent => 'Hold fingeren på aftalen';

  @override
  String get cheatTodoList => 'Huskeliste';

  @override
  String get cheatHoldTemp => 'Hold fingeren på temp.';

  @override
  String get cheatSunUv => 'Solopgang/-nedgang, UV';

  @override
  String get onboardingWelcomeTitle => 'Velkommen til Mars';

  @override
  String get onboardingWelcomeBody => 'Her er ikke så meget. Det er meningen.';

  @override
  String get onboardingShortcutsTitle => 'Dine appgenveje';

  @override
  String get onboardingShortcutsBody =>
      '[Hold på en plads] for at vælge en app. Tryk for at åbne den.';

  @override
  String get onboardingSearchBody => '[Stryg op] for at finde andre apps.';

  @override
  String get onboardingSettingsBody =>
      '[Hold fingeren på et tomt sted] for at tilpasse Mars.';

  @override
  String get onboardingRestTitle => 'Resten er op til dig';

  @override
  String get onboardingRestBody =>
      'Widgets, temaer, bevægelser. Gå på opdagelse, eller se [Oversigt over bevægelser] i Indstillinger.';

  @override
  String get onboardingSkip => 'Spring over';

  @override
  String get onboardingBack => 'Tilbage';

  @override
  String get onboardingNext => 'Næste';

  @override
  String get appMenuRename => 'Omdøb';

  @override
  String get appMenuHide => 'Skjul';

  @override
  String get appMenuInfo => 'Appoplysninger';

  @override
  String get appMenuUninstall => 'Afinstaller';

  @override
  String toastRenamed(String oldName, String newName) {
    return '„$oldName“ er omdøbt til „$newName“.';
  }

  @override
  String toastNameReset(String name) {
    return 'Navnet er nulstillet til „$name“';
  }

  @override
  String toastAppHidden(String appName) {
    return '$appName er nu skjult.';
  }

  @override
  String renameDialogTitle(String appName) {
    return 'Omdøb „$appName“';
  }

  @override
  String get renameHint => 'Skriv et nyt navn';

  @override
  String get renameErrorEmpty => 'Navnet må ikke være tomt.';

  @override
  String get renameChange => 'Skift';

  @override
  String get todoTitle => 'Huskeliste';

  @override
  String get todoClearAll => 'slet alle';

  @override
  String get todoHint => 'Skriv en opgave';

  @override
  String get calendarNoEvents => 'ingen aftaler';

  @override
  String get alarmDialogTitle => 'Opret ny alarm';

  @override
  String get marsAppsAdd => '+ tilføj app';

  @override
  String get marsAppsAddTitle => 'Tilføj via pakkenavn';

  @override
  String marsAppsRemoveTitle(String name) {
    return 'Fjern „$name“?';
  }

  @override
  String get remove => 'Fjern';

  @override
  String get add => 'Tilføj';

  @override
  String get marsAppsInvalidPackage => 'Ugyldigt pakkenavn.';

  @override
  String get marsAppsAlreadyListed => 'Findes allerede på listen.';

  @override
  String get marsAppsPlayStore => 'Google Play ↗';

  @override
  String get aboutStory1 =>
      'For nogle år siden læste jeg Digital Minimalism af Cal Newport og begyndte at tænke over, hvordan jeg kunne få mere ro og bruge min smartphone mere bevidst. Jeg kunne ikke skifte til en simpel telefon uden apps, men jeg ville gerne have min til at føles sådan. Så jeg byggede den launcher, jeg savnede.';

  @override
  String get aboutStory2 =>
      'Jeg har brugt den hver dag siden og løbende tilpasset den til min hverdag. Med tiden blev den til en hurtig og enkel startskærm med små, gennemtænkte værktøjer og bevægelser, der ikke kommer i vejen. Målet var aldrig at tilføje mere, men at gøre det enklere at bruge min telefon.';

  @override
  String get aboutStory3 =>
      'Det begyndte som et værktøj til mig selv, men blev til en måde at bruge telefonen på, som jeg gerne ville dele med andre. Måske kan det også give dig lidt mere ro og gøre det lettere at bruge din telefon mere bevidst. :)';

  @override
  String aboutWeatherAttribution(String source, String license) {
    return 'Vejrdata fra $source ($license).';
  }

  @override
  String get aboutLicense => 'licens';

  @override
  String get aboutMars =>
      'Mars — Minimalist And Really Simple. En voksende familie af små, rolige værktøjer med én fælles idé: at løse ét problem godt uden at kæmpe om din opmærksomhed. Ingen reklamer, ingen sporing, intet, der skal holde dig fanget. Lavet af én person, som tror på, at værktøjer skal hjælpe dig, ikke manipulere dig.';

  @override
  String get aboutMoreApps => 'Flere Mars-apps';

  @override
  String get aboutGetInTouch => 'Skriv til mig';

  @override
  String get aboutRate => 'Bedøm Mars Launcher';
}
