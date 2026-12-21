// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get settingsTitle => 'Nastavení';

  @override
  String get settingsCheatSheet => 'Přehled gest';

  @override
  String get settingsSetDefaultLauncher => 'Výchozí aplikace pro plochu';

  @override
  String get settingsSectionAppShortcuts => 'Zástupci aplikací';

  @override
  String get settingsAppNumber => 'Počet zástupců';

  @override
  String get settingsSwipeLeft => 'Přejeďte doleva';

  @override
  String get settingsSwipeRight => 'Přejeďte doprava';

  @override
  String get settingsClock => 'Hodiny';

  @override
  String get settingsWeather => 'Počasí';

  @override
  String get settingsBattery => 'Baterie';

  @override
  String get settingsCalendar => 'Kalendář';

  @override
  String get settingsSectionAppearance => 'Vzhled';

  @override
  String get settingsFontSize => 'Velikost písma';

  @override
  String get fontSizeSmall => 'S';

  @override
  String get fontSizeMedium => 'M';

  @override
  String get fontSizeLarge => 'L';

  @override
  String get settingsBackgroundColor => 'Barva pozadí';

  @override
  String get settingsSearchColor => 'Barva textu při hledání';

  @override
  String get settingsSectionOther => 'Ostatní';

  @override
  String get settingsKeyboardOnSearch => 'Klávesnice při hledání';

  @override
  String get settingsHiddenApps => 'Skryté aplikace';

  @override
  String get settingsMarsApps => 'Aplikace Mars';

  @override
  String get settingsAbout => 'O aplikaci';

  @override
  String get notSet => 'Nenastaveno';

  @override
  String get cancel => 'Zrušit';

  @override
  String get done => 'Hotovo';

  @override
  String get reset => 'Obnovit';

  @override
  String get weatherDialogTitle => 'Zapnout počasí?';

  @override
  String get weatherDialogBody =>
      'Pro zobrazení aktuální teploty se vaše poloha anonymně odesílá službě Open-Meteo.\n\nTyto údaje se používají jen k aktualizaci počasí, nikdy ke sledování ani k prodeji.';

  @override
  String get weatherDialogEnable => 'Zapnout';

  @override
  String get weatherPermissionRequired =>
      'Aktualizace počasí vyžaduje přístup k poloze';

  @override
  String get weatherPermissionOpenSettings =>
      'Je nutný přístup k poloze — otevírá se nastavení aplikace';

  @override
  String get cheatSheetTitle => 'Přehled gest';

  @override
  String get cheatSectionCore => 'Základy';

  @override
  String get cheatSectionNavigation => 'Navigace';

  @override
  String get cheatSectionWidgets => 'Widgety';

  @override
  String get cheatTapApp => 'Klepněte na aplikaci';

  @override
  String get cheatOpen => 'Otevřít';

  @override
  String get cheatHoldApp => 'Podržte aplikaci';

  @override
  String get cheatSetApp => 'Vybrat aplikaci';

  @override
  String get cheatHoldAnywhere => 'Podržte prázdné místo';

  @override
  String get cheatDoubleTap => 'Dvakrát klepněte';

  @override
  String get cheatToggleTheme => 'Přepnout motiv';

  @override
  String get cheatSwipeUp => 'Přejeďte nahoru';

  @override
  String get cheatSearch => 'Hledání aplikací';

  @override
  String get cheatSwipeDown => 'Přejeďte dolů';

  @override
  String cheatQuickApp(int number) {
    return 'Rychlá aplikace $number';
  }

  @override
  String get cheatTapWidget => 'Klepněte na widget';

  @override
  String get cheatOpenLinkedApp => 'Otevřít propojenou';

  @override
  String get cheatHoldClock => 'Podržte hodiny';

  @override
  String get cheatAlarmMaker => 'Nastavit budík';

  @override
  String get cheatHoldEvent => 'Podržte událost';

  @override
  String get cheatTodoList => 'Seznam úkolů';

  @override
  String get cheatHoldTemp => 'Podržte teplotu';

  @override
  String get cheatSunUv => 'Východ/západ, UV';

  @override
  String get onboardingWelcomeTitle => 'Vítejte v aplikaci Mars';

  @override
  String get onboardingWelcomeBody => 'Moc toho tu není. Právě o to jde.';

  @override
  String get onboardingShortcutsTitle => 'Zástupci aplikací';

  @override
  String get onboardingShortcutsBody =>
      '[Podržte pozici] a vyberte aplikaci. Klepnutím ji otevřete.';

  @override
  String get onboardingSearchBody =>
      '[Přejetím nahoru] najdete další aplikaci.';

  @override
  String get onboardingSettingsBody =>
      '[Podržte libovolné prázdné místo] a upravte si Mars podle sebe.';

  @override
  String get onboardingRestTitle => 'Zbytek je na vás';

  @override
  String get onboardingRestBody =>
      'Widgety, motivy, gesta. Objevujte je postupně nebo se podívejte na [přehled gest] v nastavení.';

  @override
  String get onboardingSkip => 'Přeskočit';

  @override
  String get onboardingBack => 'Zpět';

  @override
  String get onboardingNext => 'Další';

  @override
  String get appMenuRename => 'Přejmenovat';

  @override
  String get appMenuHide => 'Skrýt';

  @override
  String get appMenuInfo => 'Informace o aplikaci';

  @override
  String get appMenuUninstall => 'Odinstalovat';

  @override
  String toastRenamed(String oldName, String newName) {
    return 'Název „$oldName“ změněn na „$newName“.';
  }

  @override
  String toastNameReset(String name) {
    return 'Název obnoven na „$name“';
  }

  @override
  String toastAppHidden(String appName) {
    return 'Aplikace „$appName“ je nyní skrytá.';
  }

  @override
  String renameDialogTitle(String appName) {
    return 'Přejmenovat „$appName“';
  }

  @override
  String get renameHint => 'Zadejte nový název';

  @override
  String get renameErrorEmpty => 'Název nesmí být prázdný.';

  @override
  String get renameChange => 'Změnit';

  @override
  String get todoTitle => 'Úkoly';

  @override
  String get todoClearAll => 'smazat vše';

  @override
  String get todoHint => 'Zadejte úkol';

  @override
  String get calendarNoEvents => 'žádné události';

  @override
  String get alarmDialogTitle => 'Vytvořit nový budík';

  @override
  String get marsAppsAdd => '+ přidat aplikaci';

  @override
  String get marsAppsAddTitle => 'Přidat podle názvu balíčku';

  @override
  String marsAppsRemoveTitle(String name) {
    return 'Odebrat „$name“?';
  }

  @override
  String get remove => 'Odebrat';

  @override
  String get add => 'Přidat';

  @override
  String get marsAppsInvalidPackage => 'Neplatný název balíčku.';

  @override
  String get marsAppsAlreadyListed => 'Aplikace už je v seznamu.';

  @override
  String get marsAppsPlayStore => 'Google Play ↗';

  @override
  String get aboutStory1 =>
      'Před několika lety jsem četl knihu „Digitální minimalismus“ od Cala Newporta a začal přemýšlet, jak by chytrý telefon mohl působit klidněji a promyšleněji. Na obyčejný telefon jsem přejít nemohl, ale chtěl jsem, aby můj telefon působil stejně, a tak jsem vytvořil spouštěč, který mi chyběl.';

  @override
  String get aboutStory2 =>
      'Od té doby ho používám každý den a postupně ho upravuji podle toho, co v běžném životě potřebuji. Časem z něj vznikla rychlá a přehledná plocha s drobnými, promyšlenými nástroji a nenápadným ovládáním gesty. Nikdy mi nešlo o přidávání dalších funkcí, ale o jednodušší používání telefonu.';

  @override
  String get aboutStory3 =>
      'Z osobního nástroje se stal způsob používání telefonu, o který jsem se chtěl podělit s ostatními. Třeba i vám pomůže používat telefon o něco klidněji a s větším rozmyslem. :)';

  @override
  String aboutWeatherAttribution(String source, String license) {
    return 'Data o počasí poskytuje $source ($license).';
  }

  @override
  String get aboutLicense => 'licence';

  @override
  String get aboutMars =>
      'Mars — Minimalist And Really Simple. Rostoucí rodina malých, klidných nástrojů se společnou myšlenkou: vyřešit jeden problém dobře a nikdy nesoupeřit o vaši pozornost. Bez reklam, bez sledování, bez snahy udržet vás u obrazovky. Vytváří je jeden člověk z přesvědčení, že nástroje mají sloužit vám, ne s vámi manipulovat.';

  @override
  String get aboutMoreApps => 'Další aplikace Mars';

  @override
  String get aboutGetInTouch => 'Napište mi';

  @override
  String get aboutRate => 'Ohodnotit Mars Launcher';
}
