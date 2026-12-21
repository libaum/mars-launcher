// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get settingsTitle => 'Beállítások';

  @override
  String get settingsCheatSheet => 'Gesztusok listája';

  @override
  String get settingsSetDefaultLauncher => 'Alapértelmezett indító';

  @override
  String get settingsSectionAppShortcuts => 'Alkalmazás-parancsikonok';

  @override
  String get settingsAppNumber => 'Parancsikonok száma';

  @override
  String get settingsSwipeLeft => 'Húzz balra';

  @override
  String get settingsSwipeRight => 'Húzz jobbra';

  @override
  String get settingsClock => 'Óra';

  @override
  String get settingsWeather => 'Időjárás';

  @override
  String get settingsBattery => 'Akkumulátor';

  @override
  String get settingsCalendar => 'Naptár';

  @override
  String get settingsSectionAppearance => 'Megjelenés';

  @override
  String get settingsFontSize => 'Betűméret';

  @override
  String get fontSizeSmall => 'S';

  @override
  String get fontSizeMedium => 'M';

  @override
  String get fontSizeLarge => 'L';

  @override
  String get settingsBackgroundColor => 'Háttérszín';

  @override
  String get settingsSearchColor => 'Keresőszöveg színe';

  @override
  String get settingsSectionOther => 'Egyéb';

  @override
  String get settingsKeyboardOnSearch => 'Billentyűzet kereséskor';

  @override
  String get settingsHiddenApps => 'Rejtett alkalmazások';

  @override
  String get settingsMarsApps => 'Mars-alkalmazások';

  @override
  String get settingsAbout => 'Névjegy';

  @override
  String get notSet => 'Nincs beállítva';

  @override
  String get cancel => 'Mégse';

  @override
  String get done => 'Kész';

  @override
  String get reset => 'Visszaállítás';

  @override
  String get weatherDialogTitle => 'Időjárás bekapcsolása?';

  @override
  String get weatherDialogBody =>
      'Az aktuális hőmérséklet megjelenítéséhez névtelenül elküldjük a tartózkodási helyedet az Open-Meteo számára.\n\nEzeket az adatokat csak az időjárás frissítésére használjuk, és soha nem követjük nyomon vagy értékesítjük őket.';

  @override
  String get weatherDialogEnable => 'Bekapcsolás';

  @override
  String get weatherPermissionRequired =>
      'Az időjárás frissítéséhez helyhozzáférés szükséges';

  @override
  String get weatherPermissionOpenSettings =>
      'Helyhozzáférés szükséges — alkalmazásbeállítások megnyitása';

  @override
  String get cheatSheetTitle => 'Gesztusok listája';

  @override
  String get cheatSectionCore => 'Alapok';

  @override
  String get cheatSectionNavigation => 'Navigáció';

  @override
  String get cheatSectionWidgets => 'Widgetek';

  @override
  String get cheatTapApp => 'Koppints az appra';

  @override
  String get cheatOpen => 'Megnyitás';

  @override
  String get cheatHoldApp => 'Nyomd hosszan az appot';

  @override
  String get cheatSetApp => 'Alkalmazás beállítása';

  @override
  String get cheatHoldAnywhere => 'Nyomd hosszan üres helyen';

  @override
  String get cheatDoubleTap => 'Dupla koppintás';

  @override
  String get cheatToggleTheme => 'Témaváltás';

  @override
  String get cheatSwipeUp => 'Húzz felfelé';

  @override
  String get cheatSearch => 'Keresés';

  @override
  String get cheatSwipeDown => 'Húzz lefelé';

  @override
  String cheatQuickApp(int number) {
    return 'Gyorsindítás $number';
  }

  @override
  String get cheatTapWidget => 'Koppints a widgetre';

  @override
  String get cheatOpenLinkedApp => 'Társított app indítása';

  @override
  String get cheatHoldClock => 'Nyomd hosszan az órát';

  @override
  String get cheatAlarmMaker => 'Új ébresztő beállítása';

  @override
  String get cheatHoldEvent => 'Nyomd hosszan az eseményt';

  @override
  String get cheatTodoList => 'Teendőlista';

  @override
  String get cheatHoldTemp => 'Nyomd hosszan a hőfokot';

  @override
  String get cheatSunUv => 'Napkelte/napnyugta, UV';

  @override
  String get onboardingWelcomeTitle => 'Üdv a Marson';

  @override
  String get onboardingWelcomeBody => 'Nincs itt sok minden. Pont ez a lényeg.';

  @override
  String get onboardingShortcutsTitle => 'Parancsikonjaid';

  @override
  String get onboardingShortcutsBody =>
      '[Tartsd lenyomva a helyet] egy alkalmazás beállításához. Koppints rá a megnyitáshoz.';

  @override
  String get onboardingSearchBody =>
      '[Húzz felfelé] más alkalmazások kereséséhez.';

  @override
  String get onboardingSettingsBody =>
      'A Mars testreszabásához [tartsd lenyomva a képernyő bármelyik üres részét].';

  @override
  String get onboardingRestTitle => 'A többi rád vár';

  @override
  String get onboardingRestBody =>
      'Widgetek, témák, gesztusok. Fedezd fel őket menet közben, vagy a Beállításokban nyisd meg a [Gesztusok listája] menüpontot.';

  @override
  String get onboardingSkip => 'Kihagyás';

  @override
  String get onboardingBack => 'Vissza';

  @override
  String get onboardingNext => 'Tovább';

  @override
  String get appMenuRename => 'Átnevezés';

  @override
  String get appMenuHide => 'Elrejtés';

  @override
  String get appMenuInfo => 'Alkalmazásinformációk';

  @override
  String get appMenuUninstall => 'Eltávolítás';

  @override
  String toastRenamed(String oldName, String newName) {
    return '„$oldName” átnevezve erre: „$newName”.';
  }

  @override
  String toastNameReset(String name) {
    return 'Név visszaállítva: „$name”';
  }

  @override
  String toastAppHidden(String appName) {
    return '$appName elrejtve.';
  }

  @override
  String renameDialogTitle(String appName) {
    return '„$appName” átnevezése';
  }

  @override
  String get renameHint => 'Új név';

  @override
  String get renameErrorEmpty => 'A név nem lehet üres.';

  @override
  String get renameChange => 'Módosítás';

  @override
  String get todoTitle => 'Teendők';

  @override
  String get todoClearAll => 'összes törlése';

  @override
  String get todoHint => 'Új teendő';

  @override
  String get calendarNoEvents => 'nincs esemény';

  @override
  String get alarmDialogTitle => 'Új ébresztő beállítása';

  @override
  String get marsAppsAdd => '+ app hozzáadása';

  @override
  String get marsAppsAddTitle => 'Hozzáadás csomagnév alapján';

  @override
  String marsAppsRemoveTitle(String name) {
    return '„$name” eltávolítása?';
  }

  @override
  String get remove => 'Eltávolítás';

  @override
  String get add => 'Hozzáadás';

  @override
  String get marsAppsInvalidPackage => 'Érvénytelen csomagnév.';

  @override
  String get marsAppsAlreadyListed => 'Már szerepel a listán.';

  @override
  String get marsAppsPlayStore => 'Google Play ↗';

  @override
  String get aboutStory1 =>
      'Néhány éve elolvastam Cal Newport Digitális minimalizmus című könyvét, és azon kezdtem gondolkodni, hogyan használhatnám nyugodtabban és tudatosabban az okostelefonomat. Nem tudtam egyszerű, alkalmazások nélküli telefonra váltani, de szerettem volna, ha az enyém is hasonlóan egyszerű. Így elkészítettem azt a kezdőképernyőt, ami nekem hiányzott.';

  @override
  String get aboutStory2 =>
      'Azóta naponta használom, és apránként a mindennapjaimhoz igazítottam. Idővel gyors, letisztult kezdőképernyő lett belőle, átgondolt kis eszközökkel és gesztusokkal, amelyek nem vonják el a figyelmet. Sosem az volt a cél, hogy egyre többet tudjon, hanem hogy egyszerűbb legyen használni a telefonomat.';

  @override
  String get aboutStory3 =>
      'Ami személyes eszköznek indult, azt végül másokkal is meg akartam osztani. Talán neked is segít, hogy nyugodtabban és tudatosabban használd a telefonodat. :)';

  @override
  String aboutWeatherAttribution(String source, String license) {
    return 'Időjárási adatok: $source ($license).';
  }

  @override
  String get aboutLicense => 'licenc';

  @override
  String get aboutMars =>
      'Mars — Minimalist And Really Simple. Kis, visszafogott eszközök egyre bővülő családja, amely egyetlen közös elvet követ: minden eszköz egy feladatot old meg jól, és soha nem küzd a figyelmedért. Nincsenek reklámok, nincs követés, és semmi, ami szándékosan a telefonhoz kötne. Egyetlen ember készíti őket, meggyőződésből — azért, hogy téged szolgáljanak, ne pedig befolyásoljanak.';

  @override
  String get aboutMoreApps => 'További Mars-alkalmazások';

  @override
  String get aboutGetInTouch => 'Írj nekem';

  @override
  String get aboutRate => 'Mars Launcher értékelése';
}
