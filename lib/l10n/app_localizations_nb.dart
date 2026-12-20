// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String get settingsTitle => 'Innstillinger';

  @override
  String get settingsCheatSheet => 'Oversikt over bevegelser';

  @override
  String get settingsSetDefaultLauncher => 'Standard startskjermapp';

  @override
  String get settingsSectionAppShortcuts => 'Appsnarveier';

  @override
  String get settingsAppNumber => 'Antall appsnarveier';

  @override
  String get settingsSwipeLeft => 'Sveip mot venstre';

  @override
  String get settingsSwipeRight => 'Sveip mot høyre';

  @override
  String get settingsClock => 'Klokke';

  @override
  String get settingsWeather => 'Vær';

  @override
  String get settingsBattery => 'Batteri';

  @override
  String get settingsCalendar => 'Kalender';

  @override
  String get settingsSectionAppearance => 'Utseende';

  @override
  String get settingsFontSize => 'Skriftstørrelse';

  @override
  String get fontSizeSmall => 'S';

  @override
  String get fontSizeMedium => 'M';

  @override
  String get fontSizeLarge => 'L';

  @override
  String get settingsBackgroundColor => 'Bakgrunnsfarge';

  @override
  String get settingsSearchColor => 'Farge på appsøk';

  @override
  String get settingsSectionOther => 'Annet';

  @override
  String get settingsKeyboardOnSearch => 'Tastatur ved appsøk';

  @override
  String get settingsHiddenApps => 'Skjulte apper';

  @override
  String get settingsMarsApps => 'Mars-apper';

  @override
  String get settingsAbout => 'Om';

  @override
  String get notSet => 'Ikke valgt';

  @override
  String get cancel => 'Avbryt';

  @override
  String get done => 'Ferdig';

  @override
  String get reset => 'Tilbakestill';

  @override
  String get weatherDialogTitle => 'Slå på vær?';

  @override
  String get weatherDialogBody =>
      'For å vise gjeldende temperatur sendes posisjonen din anonymt til Open-Meteo.\n\nDisse dataene brukes bare til å oppdatere værinformasjonen og spores eller selges aldri.';

  @override
  String get weatherDialogEnable => 'Slå på';

  @override
  String get weatherPermissionRequired =>
      'Posisjonstillatelse kreves for væroppdateringer';

  @override
  String get weatherPermissionOpenSettings =>
      'Posisjonstilgang kreves – åpner appinnstillingene';

  @override
  String get cheatSheetTitle => 'Oversikt over bevegelser';

  @override
  String get cheatSectionCore => 'Grunnleggende';

  @override
  String get cheatSectionNavigation => 'Navigering';

  @override
  String get cheatSectionWidgets => 'Widgeter';

  @override
  String get cheatTapApp => 'Trykk på app';

  @override
  String get cheatOpen => 'Åpne';

  @override
  String get cheatHoldApp => 'Trykk og hold på app';

  @override
  String get cheatSetApp => 'Velg app';

  @override
  String get cheatHoldAnywhere => 'Trykk og hold på tomrom';

  @override
  String get cheatDoubleTap => 'Dobbelttrykk';

  @override
  String get cheatToggleTheme => 'Bytt tema';

  @override
  String get cheatSwipeUp => 'Sveip opp';

  @override
  String get cheatSearch => 'Appsøk';

  @override
  String get cheatSwipeDown => 'Sveip ned';

  @override
  String cheatQuickApp(int number) {
    return 'Hurtigapp $number';
  }

  @override
  String get cheatTapWidget => 'Trykk på widget';

  @override
  String get cheatOpenLinkedApp => 'Åpne tilknyttet app';

  @override
  String get cheatHoldClock => 'Trykk og hold på klokke';

  @override
  String get cheatAlarmMaker => 'Opprett alarm';

  @override
  String get cheatHoldEvent => 'Trykk og hold på avtale';

  @override
  String get cheatTodoList => 'Oppgaveliste';

  @override
  String get cheatHoldTemp => 'Trykk og hold på temp.';

  @override
  String get cheatSunUv => 'Sol opp/ned, UV';

  @override
  String get onboardingWelcomeTitle => 'Velkommen til Mars';

  @override
  String get onboardingWelcomeBody => 'Ikke mye her. Det er poenget.';

  @override
  String get onboardingShortcutsTitle => 'Appsnarveiene dine';

  @override
  String get onboardingShortcutsBody =>
      '[Trykk og hold på en plass] for å velge en app. Trykk for å åpne den.';

  @override
  String get onboardingSearchBody => '[Sveip opp] for å finne andre apper.';

  @override
  String get onboardingSettingsBody =>
      '[Trykk og hold på et tomt sted] for å tilpasse Mars.';

  @override
  String get onboardingRestTitle => 'Resten er opp til deg';

  @override
  String get onboardingRestBody =>
      'Widgeter, temaer og bevegelser. Utforsk dem underveis, eller se [Oversikt over bevegelser] i Innstillinger.';

  @override
  String get onboardingSkip => 'Hopp over';

  @override
  String get onboardingBack => 'Tilbake';

  @override
  String get onboardingNext => 'Neste';

  @override
  String get appMenuRename => 'Gi nytt navn';

  @override
  String get appMenuHide => 'Skjul';

  @override
  String get appMenuInfo => 'Appinfo';

  @override
  String get appMenuUninstall => 'Avinstaller';

  @override
  String toastRenamed(String oldName, String newName) {
    return 'Endret navnet fra „$oldName“ til „$newName“.';
  }

  @override
  String toastNameReset(String name) {
    return 'Navnet er tilbakestilt til „$name“';
  }

  @override
  String toastAppHidden(String appName) {
    return '$appName er nå skjult.';
  }

  @override
  String renameDialogTitle(String appName) {
    return 'Gi „$appName“ nytt navn';
  }

  @override
  String get renameHint => 'Skriv inn nytt navn';

  @override
  String get renameErrorEmpty => 'Navnet kan ikke være tomt.';

  @override
  String get renameChange => 'Endre';

  @override
  String get todoTitle => 'Oppgaver';

  @override
  String get todoClearAll => 'slett alle';

  @override
  String get todoHint => 'Skriv inn en oppgave';

  @override
  String get calendarNoEvents => 'ingen avtaler';

  @override
  String get alarmDialogTitle => 'Opprett ny alarm';

  @override
  String get marsAppsAdd => '+ legg til app';

  @override
  String get marsAppsAddTitle => 'Legg til med pakkenavn';

  @override
  String marsAppsRemoveTitle(String name) {
    return 'Fjerne „$name“?';
  }

  @override
  String get remove => 'Fjern';

  @override
  String get add => 'Legg til';

  @override
  String get marsAppsInvalidPackage => 'Ugyldig pakkenavn.';

  @override
  String get marsAppsAlreadyListed => 'Allerede i listen.';

  @override
  String get marsAppsPlayStore => 'Google Play ↗';

  @override
  String get aboutStory1 =>
      'For noen år siden leste jeg Digital Minimalism av Cal Newport og begynte å tenke på hvordan det kunne føles å bruke en smarttelefon på en roligere og mer bevisst måte. Jeg kunne ikke bytte til en enkel telefon uten apper, men jeg ville at min skulle føles slik, så jeg laget startskjermappen jeg savnet.';

  @override
  String get aboutStory2 =>
      'Jeg har brukt den hver dag siden den gang og gradvis tilpasset den til hverdagen min. Over tid utviklet den seg til en rask og fokusert startskjerm, med små, gjennomtenkte verktøy og bevegelsesstyrte funksjoner som holder seg i bakgrunnen. Målet var aldri å legge til mer, men å gjøre det enklere å bruke telefonen.';

  @override
  String get aboutStory3 =>
      'Det som startet som et personlig verktøy, ble til en måte å bruke telefonen på som jeg ønsket å dele med andre. Kanskje kan den også gjøre telefonbruken din litt roligere og mer bevisst. :)';

  @override
  String aboutWeatherAttribution(String source, String license) {
    return 'Værdata fra $source ($license).';
  }

  @override
  String get aboutLicense => 'lisens';

  @override
  String get aboutMars =>
      'Mars — Minimalist And Really Simple. En voksende familie av små, rolige verktøy bygget rundt én idé: å løse ett problem godt, uten å kjempe om oppmerksomheten din. Ingen reklame, ingen sporing, ingenting som er laget for å gjøre deg avhengig. Laget av én person, av overbevisning – verktøy som hjelper deg, ikke manipulerer deg.';

  @override
  String get aboutMoreApps => 'Flere Mars-apper';

  @override
  String get aboutGetInTouch => 'Ta kontakt';

  @override
  String get aboutRate => 'Vurder Mars Launcher';
}
