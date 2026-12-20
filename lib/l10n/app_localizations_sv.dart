// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get settingsTitle => 'Inställningar';

  @override
  String get settingsCheatSheet => 'Gestöversikt';

  @override
  String get settingsSetDefaultLauncher => 'Standardapp för startskärmen';

  @override
  String get settingsSectionAppShortcuts => 'Appgenvägar';

  @override
  String get settingsAppNumber => 'Antal appgenvägar';

  @override
  String get settingsSwipeLeft => 'Svep åt vänster';

  @override
  String get settingsSwipeRight => 'Svep åt höger';

  @override
  String get settingsClock => 'Klocka';

  @override
  String get settingsWeather => 'Väder';

  @override
  String get settingsBattery => 'Batteri';

  @override
  String get settingsCalendar => 'Kalender';

  @override
  String get settingsSectionAppearance => 'Utseende';

  @override
  String get settingsFontSize => 'Teckenstorlek';

  @override
  String get fontSizeSmall => 'S';

  @override
  String get fontSizeMedium => 'M';

  @override
  String get fontSizeLarge => 'L';

  @override
  String get settingsBackgroundColor => 'Bakgrundsfärg';

  @override
  String get settingsSearchColor => 'Söktextens färg';

  @override
  String get settingsSectionOther => 'Övrigt';

  @override
  String get settingsKeyboardOnSearch => 'Tangentbord vid sökning';

  @override
  String get settingsHiddenApps => 'Dolda appar';

  @override
  String get settingsMarsApps => 'Mars-appar';

  @override
  String get settingsAbout => 'Om';

  @override
  String get notSet => 'Inte vald';

  @override
  String get cancel => 'Avbryt';

  @override
  String get done => 'Klart';

  @override
  String get reset => 'Återställ';

  @override
  String get weatherDialogTitle => 'Aktivera väder?';

  @override
  String get weatherDialogBody =>
      'För att visa aktuell temperatur skickas din plats anonymt till Open-Meteo.\n\nUppgifterna används bara för väderuppdateringar och spåras eller säljs aldrig.';

  @override
  String get weatherDialogEnable => 'Aktivera';

  @override
  String get weatherPermissionRequired =>
      'Platsåtkomst krävs för väderuppdateringar';

  @override
  String get weatherPermissionOpenSettings =>
      'Platsåtkomst krävs – öppnar appinställningarna';

  @override
  String get cheatSheetTitle => 'Gestöversikt';

  @override
  String get cheatSectionCore => 'Grunderna';

  @override
  String get cheatSectionNavigation => 'Navigering';

  @override
  String get cheatSectionWidgets => 'Widgetar';

  @override
  String get cheatTapApp => 'Tryck på app';

  @override
  String get cheatOpen => 'Öppna';

  @override
  String get cheatHoldApp => 'Tryck länge på app';

  @override
  String get cheatSetApp => 'Välj app';

  @override
  String get cheatHoldAnywhere => 'Tryck länge på tom yta';

  @override
  String get cheatDoubleTap => 'Dubbeltryck';

  @override
  String get cheatToggleTheme => 'Byt tema';

  @override
  String get cheatSwipeUp => 'Svep uppåt';

  @override
  String get cheatSearch => 'Sök';

  @override
  String get cheatSwipeDown => 'Svep nedåt';

  @override
  String cheatQuickApp(int number) {
    return 'Snabbapp $number';
  }

  @override
  String get cheatTapWidget => 'Tryck på widget';

  @override
  String get cheatOpenLinkedApp => 'Öppna vald app';

  @override
  String get cheatHoldClock => 'Tryck länge på klocka';

  @override
  String get cheatAlarmMaker => 'Skapa alarm';

  @override
  String get cheatHoldEvent => 'Tryck länge på händelse';

  @override
  String get cheatTodoList => 'Att-göra-lista';

  @override
  String get cheatHoldTemp => 'Tryck länge på temp.';

  @override
  String get cheatSunUv => 'Solupp-/nedgång, UV';

  @override
  String get onboardingWelcomeTitle => 'Välkommen till Mars';

  @override
  String get onboardingWelcomeBody => 'Inte mycket här. Det är meningen.';

  @override
  String get onboardingShortcutsTitle => 'Dina appgenvägar';

  @override
  String get onboardingShortcutsBody =>
      '[Tryck länge på en plats] och välj app. Tryck för att öppna.';

  @override
  String get onboardingSearchBody => '[Svep uppåt] för att hitta andra appar.';

  @override
  String get onboardingSettingsBody =>
      '[Tryck länge på en tom yta] för att anpassa Mars.';

  @override
  String get onboardingRestTitle => 'Resten upptäcker du';

  @override
  String get onboardingRestBody =>
      'Widgetar, teman, gester. Upptäck dem efter hand eller kika på [gestöversikten] i inställningarna.';

  @override
  String get onboardingSkip => 'Hoppa över';

  @override
  String get onboardingBack => 'Tillbaka';

  @override
  String get onboardingNext => 'Nästa';

  @override
  String get appMenuRename => 'Byt namn';

  @override
  String get appMenuHide => 'Dölj';

  @override
  String get appMenuInfo => 'Appinfo';

  @override
  String get appMenuUninstall => 'Avinstallera';

  @override
  String toastRenamed(String oldName, String newName) {
    return '”$oldName” har bytt namn till ”$newName”.';
  }

  @override
  String toastNameReset(String name) {
    return 'Namnet återställdes till ”$name”';
  }

  @override
  String toastAppHidden(String appName) {
    return '$appName är nu dold';
  }

  @override
  String renameDialogTitle(String appName) {
    return 'Byt namn på ”$appName”';
  }

  @override
  String get renameHint => 'Ange nytt namn';

  @override
  String get renameErrorEmpty => 'Namnet får inte vara tomt.';

  @override
  String get renameChange => 'Ändra';

  @override
  String get todoTitle => 'Att göra';

  @override
  String get todoClearAll => 'rensa alla';

  @override
  String get todoHint => 'Ange något att göra';

  @override
  String get calendarNoEvents => 'inga händelser';

  @override
  String get alarmDialogTitle => 'Skapa nytt alarm';

  @override
  String get marsAppsAdd => '+ lägg till app';

  @override
  String get marsAppsAddTitle => 'Lägg till med paketnamn';

  @override
  String marsAppsRemoveTitle(String name) {
    return 'Ta bort ”$name”?';
  }

  @override
  String get remove => 'Ta bort';

  @override
  String get add => 'Lägg till';

  @override
  String get marsAppsInvalidPackage => 'Ogiltigt paketnamn.';

  @override
  String get marsAppsAlreadyListed => 'Finns redan i listan.';

  @override
  String get marsAppsPlayStore => 'Google Play ↗';

  @override
  String get aboutStory1 =>
      'För några år sedan läste jag Cal Newports Digital Minimalism och började fundera på hur mobilen kunde kännas lugnare och användas mer medvetet. Jag kunde inte byta till en enkel mobil utan appar, men ville att min skulle kännas så. Därför byggde jag startappen jag saknade.';

  @override
  String get aboutStory2 =>
      'Sedan dess har jag använt den varje dag och steg för steg anpassat den efter mitt liv. Med tiden blev den en snabb och avskalad startskärm med små, genomtänkta verktyg och gester som inte är i vägen. Målet var aldrig att lägga till mer, utan att göra mobilen enklare att använda.';

  @override
  String get aboutStory3 =>
      'Det som började som ett verktyg för eget bruk blev ett sätt att använda mobilen som jag ville dela med andra. Kanske kan det göra din mobil lite lugnare och hjälpa dig att använda den mer medvetet också. :)';

  @override
  String aboutWeatherAttribution(String source, String license) {
    return 'Väderdata från $source ($license).';
  }

  @override
  String get aboutLicense => 'licens';

  @override
  String get aboutMars =>
      'Mars — Minimalist And Really Simple. En växande familj av små, lugna verktyg med en gemensam idé: lös ett problem väl och konkurrera aldrig om din uppmärksamhet. Ingen reklam, ingen spårning, inget som är byggt för att hålla dig fast. Verktygen är skapade av en person som tror på idén – för att hjälpa dig, inte manipulera dig.';

  @override
  String get aboutMoreApps => 'Fler Mars-appar';

  @override
  String get aboutGetInTouch => 'Kontakta utvecklaren';

  @override
  String get aboutRate => 'Betygsätt Mars Launcher';
}
