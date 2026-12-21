// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get settingsCheatSheet => 'Gestenübersicht';

  @override
  String get settingsSetDefaultLauncher => 'Standard-Launcher wählen';

  @override
  String get settingsSectionAppShortcuts => 'App-Verknüpfungen';

  @override
  String get settingsAppNumber => 'Anzahl der Apps';

  @override
  String get settingsSwipeLeft => 'Nach links wischen';

  @override
  String get settingsSwipeRight => 'Nach rechts wischen';

  @override
  String get settingsClock => 'Uhr';

  @override
  String get settingsWeather => 'Wetter';

  @override
  String get settingsBattery => 'Akku';

  @override
  String get settingsCalendar => 'Kalender';

  @override
  String get settingsSectionAppearance => 'Darstellung';

  @override
  String get settingsFontSize => 'Schriftgröße';

  @override
  String get fontSizeSmall => 'S';

  @override
  String get fontSizeMedium => 'M';

  @override
  String get fontSizeLarge => 'L';

  @override
  String get settingsBackgroundColor => 'Hintergrundfarbe';

  @override
  String get settingsSearchColor => 'Suchfarbe';

  @override
  String get settingsSectionOther => 'Sonstiges';

  @override
  String get settingsKeyboardOnSearch => 'Tastatur in der Suche';

  @override
  String get settingsHiddenApps => 'Ausgeblendete Apps';

  @override
  String get settingsMarsApps => 'Mars-Apps';

  @override
  String get settingsAbout => 'Über';

  @override
  String get notSet => 'Nicht festgelegt';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get done => 'Fertig';

  @override
  String get reset => 'Zurücksetzen';

  @override
  String get weatherDialogTitle => 'Wetter aktivieren?';

  @override
  String get weatherDialogBody =>
      'Um die aktuelle Temperatur anzuzeigen, wird dein Standort anonym an Open-Meteo gesendet.\n\nDiese Daten werden nur zur Anzeige des Wetters verwendet und weder nachverfolgt noch verkauft.';

  @override
  String get weatherDialogEnable => 'Aktivieren';

  @override
  String get weatherPermissionRequired =>
      'Für aktuelle Wetterdaten wird dein Standort benötigt';

  @override
  String get weatherPermissionOpenSettings =>
      'Standortzugriff nötig – App-Einstellungen werden geöffnet';

  @override
  String get cheatSheetTitle => 'Gestenübersicht';

  @override
  String get cheatSectionCore => 'Grundlagen';

  @override
  String get cheatSectionNavigation => 'Navigation';

  @override
  String get cheatSectionWidgets => 'Widgets';

  @override
  String get cheatTapApp => 'App antippen';

  @override
  String get cheatOpen => 'Öffnen';

  @override
  String get cheatHoldApp => 'App halten';

  @override
  String get cheatSetApp => 'App auswählen';

  @override
  String get cheatHoldAnywhere => 'Irgendwo halten';

  @override
  String get cheatDoubleTap => 'Doppeltippen';

  @override
  String get cheatToggleTheme => 'Design wechseln';

  @override
  String get cheatSwipeUp => 'Nach oben wischen';

  @override
  String get cheatSearch => 'App-Suche';

  @override
  String get cheatSwipeDown => 'Nach unten wischen';

  @override
  String cheatQuickApp(int number) {
    return 'Schnellzugriff $number';
  }

  @override
  String get cheatTapWidget => 'Widget antippen';

  @override
  String get cheatOpenLinkedApp => 'Verknüpfte App öffnen';

  @override
  String get cheatHoldClock => 'Uhr halten';

  @override
  String get cheatAlarmMaker => 'Wecker stellen';

  @override
  String get cheatHoldEvent => 'Termin halten';

  @override
  String get cheatTodoList => 'Aufgabenliste';

  @override
  String get cheatHoldTemp => 'Temp. halten';

  @override
  String get cheatSunUv => 'Sonnenzeiten, UV';

  @override
  String get onboardingWelcomeTitle => 'Willkommen bei Mars';

  @override
  String get onboardingWelcomeBody =>
      'Hier ist nicht viel. Genau darum geht es.';

  @override
  String get onboardingShortcutsTitle => 'Deine App-Verknüpfungen';

  @override
  String get onboardingShortcutsBody =>
      '[Platz gedrückt halten], um eine App festzulegen. Zum Öffnen antippen.';

  @override
  String get onboardingSearchBody =>
      '[Nach oben wischen], um weitere Apps zu finden.';

  @override
  String get onboardingSettingsBody =>
      '[Halte eine freie Stelle gedrückt], um Mars anzupassen.';

  @override
  String get onboardingRestTitle => 'Der Rest gehört dir';

  @override
  String get onboardingRestBody =>
      'Widgets, Designs, Gesten. Entdecke sie nach und nach oder schau in die [Gestenübersicht] in den Einstellungen.';

  @override
  String get onboardingSkip => 'Überspringen';

  @override
  String get onboardingBack => 'Zurück';

  @override
  String get onboardingNext => 'Weiter';

  @override
  String get appMenuRename => 'Umbenennen';

  @override
  String get appMenuHide => 'Ausblenden';

  @override
  String get appMenuInfo => 'App-Info';

  @override
  String get appMenuUninstall => 'Deinstallieren';

  @override
  String toastRenamed(String oldName, String newName) {
    return '„$oldName“ in „$newName“ umbenannt.';
  }

  @override
  String toastNameReset(String name) {
    return 'Name auf „$name“ zurückgesetzt';
  }

  @override
  String toastAppHidden(String appName) {
    return '$appName ist jetzt ausgeblendet.';
  }

  @override
  String renameDialogTitle(String appName) {
    return '„$appName“ umbenennen';
  }

  @override
  String get renameHint => 'Neuen Namen eingeben';

  @override
  String get renameErrorEmpty => 'Der Name darf nicht leer sein.';

  @override
  String get renameChange => 'Ändern';

  @override
  String get todoTitle => 'Aufgaben';

  @override
  String get todoClearAll => 'alle löschen';

  @override
  String get todoHint => 'Aufgabe eingeben';

  @override
  String get calendarNoEvents => 'keine Termine';

  @override
  String get alarmDialogTitle => 'Neuen Wecker stellen';

  @override
  String get marsAppsAdd => '+ App hinzufügen';

  @override
  String get marsAppsAddTitle => 'Per Paketnamen hinzufügen';

  @override
  String marsAppsRemoveTitle(String name) {
    return '„$name“ entfernen?';
  }

  @override
  String get remove => 'Entfernen';

  @override
  String get add => 'Hinzufügen';

  @override
  String get marsAppsInvalidPackage => 'Ungültiger Paketname.';

  @override
  String get marsAppsAlreadyListed => 'Bereits in der Liste.';

  @override
  String get marsAppsPlayStore => 'Play Store ↗';

  @override
  String get aboutStory1 =>
      'Vor ein paar Jahren habe ich Cal Newports „Digitaler Minimalismus“ gelesen und angefangen, darüber nachzudenken, wie sich ein Smartphone ruhiger und bewusster anfühlen könnte. Auf ein Dumbphone umzusteigen kam für mich nicht infrage, aber meins sollte sich so anfühlen. Also habe ich den Launcher gebaut, der mir gefehlt hat.';

  @override
  String get aboutStory2 =>
      'Seitdem nutze ich ihn jeden Tag und passe ihn nach und nach an meinen Alltag an. Mit der Zeit ist daraus ein schneller Startbildschirm geworden, der sich auf das Wesentliche konzentriert – mit kleinen, durchdachten Werkzeugen und Gesten, die sich nicht in den Vordergrund drängen. Es ging nie darum, immer mehr hinzuzufügen, sondern die Nutzung meines Handys einfacher zu machen.';

  @override
  String get aboutStory3 =>
      'Was als Werkzeug für mich selbst begann, wurde zu dem Handy-Erlebnis, das ich mit anderen teilen wollte. Vielleicht fühlt sich auch dein Handy damit ein bisschen ruhiger und bewusster an. :)';

  @override
  String aboutWeatherAttribution(String source, String license) {
    return 'Wetterdaten von $source ($license).';
  }

  @override
  String get aboutLicense => 'Lizenz';

  @override
  String get aboutMars =>
      'Mars — Minimalist And Really Simple. Eine wachsende Familie kleiner, ruhiger Tools nach einer Idee: ein Problem gut lösen und nie um deine Aufmerksamkeit kämpfen. Keine Werbung, kein Tracking, nichts, das dich fesseln soll. Von einer Person gemacht, aus Überzeugung — Werkzeuge, die für dich arbeiten, nicht gegen dich.';

  @override
  String get aboutMoreApps => 'Weitere Mars-Apps';

  @override
  String get aboutGetInTouch => 'Kontakt';

  @override
  String get aboutRate => 'Mars Launcher bewerten';
}
