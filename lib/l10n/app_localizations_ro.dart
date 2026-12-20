// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get settingsTitle => 'Setări';

  @override
  String get settingsCheatSheet => 'Lista gesturilor';

  @override
  String get settingsSetDefaultLauncher => 'Lansator prestabilit';

  @override
  String get settingsSectionAppShortcuts => 'Comenzi rapide';

  @override
  String get settingsAppNumber => 'Număr de aplicații';

  @override
  String get settingsSwipeLeft => 'Glisați la stânga';

  @override
  String get settingsSwipeRight => 'Glisați la dreapta';

  @override
  String get settingsClock => 'Ceas';

  @override
  String get settingsWeather => 'Vreme';

  @override
  String get settingsBattery => 'Baterie';

  @override
  String get settingsCalendar => 'Calendar';

  @override
  String get settingsSectionAppearance => 'Aspect';

  @override
  String get settingsFontSize => 'Dimensiunea fontului';

  @override
  String get fontSizeSmall => 'S';

  @override
  String get fontSizeMedium => 'M';

  @override
  String get fontSizeLarge => 'L';

  @override
  String get settingsBackgroundColor => 'Culoarea de fundal';

  @override
  String get settingsSearchColor => 'Culoarea căutării';

  @override
  String get settingsSectionOther => 'Altele';

  @override
  String get settingsKeyboardOnSearch => 'Tastatură la căutare';

  @override
  String get settingsHiddenApps => 'Aplicații ascunse';

  @override
  String get settingsMarsApps => 'Aplicațiile Mars';

  @override
  String get settingsAbout => 'Despre';

  @override
  String get notSet => 'Nesetat';

  @override
  String get cancel => 'Anulați';

  @override
  String get done => 'Gata';

  @override
  String get reset => 'Resetați';

  @override
  String get weatherDialogTitle => 'Activați afișarea vremii?';

  @override
  String get weatherDialogBody =>
      'Pentru a afișa temperatura actuală, locația dvs. este trimisă anonim către Open-Meteo.\n\nAceste date sunt folosite doar pentru actualizări meteo și nu sunt niciodată folosite pentru urmărire sau vândute.';

  @override
  String get weatherDialogEnable => 'Activați';

  @override
  String get weatherPermissionRequired =>
      'Actualizările meteo necesită acces la locație';

  @override
  String get weatherPermissionOpenSettings =>
      'E necesar accesul la locație — se deschid setările aplicației';

  @override
  String get cheatSheetTitle => 'Lista gesturilor';

  @override
  String get cheatSectionCore => 'Gesturi de bază';

  @override
  String get cheatSectionNavigation => 'Navigare';

  @override
  String get cheatSectionWidgets => 'Widgeturi';

  @override
  String get cheatTapApp => 'Atingeți aplicația';

  @override
  String get cheatOpen => 'Deschideți';

  @override
  String get cheatHoldApp => 'Atingeți lung aplicația';

  @override
  String get cheatSetApp => 'Alegeți aplicația';

  @override
  String get cheatHoldAnywhere => 'Atingeți lung zona goală';

  @override
  String get cheatDoubleTap => 'Atingeți de două ori';

  @override
  String get cheatToggleTheme => 'Schimbați tema';

  @override
  String get cheatSwipeUp => 'Glisați în sus';

  @override
  String get cheatSearch => 'Căutare';

  @override
  String get cheatSwipeDown => 'Glisați în jos';

  @override
  String cheatQuickApp(int number) {
    return 'Aplicație rapidă $number';
  }

  @override
  String get cheatTapWidget => 'Atingeți widgetul';

  @override
  String get cheatOpenLinkedApp => 'Aplicația asociată';

  @override
  String get cheatHoldClock => 'Atingeți lung ceasul';

  @override
  String get cheatAlarmMaker => 'Creați o alarmă';

  @override
  String get cheatHoldEvent => 'Atingeți lung evenimentul';

  @override
  String get cheatTodoList => 'Lista de sarcini';

  @override
  String get cheatHoldTemp => 'Atingeți lung temp.';

  @override
  String get cheatSunUv => 'Răsărit/apus, UV';

  @override
  String get onboardingWelcomeTitle => 'Bun venit pe Mars';

  @override
  String get onboardingWelcomeBody =>
      'Nu e mare lucru aici. Tocmai asta e ideea.';

  @override
  String get onboardingShortcutsTitle => 'Comenzile rapide';

  @override
  String get onboardingShortcutsBody =>
      '[Atingeți lung o poziție] și alegeți aplicația. O deschideți cu o atingere.';

  @override
  String get onboardingSearchBody =>
      '[Glisați în sus] pentru a găsi orice altă aplicație.';

  @override
  String get onboardingSettingsBody =>
      '[Atingeți lung orice zonă liberă] pentru a personaliza Mars.';

  @override
  String get onboardingRestTitle => 'Restul îl descoperiți';

  @override
  String get onboardingRestBody =>
      'Widgeturi, teme, gesturi. Descoperiți-le pe parcurs sau consultați [lista gesturilor] din setări.';

  @override
  String get onboardingSkip => 'Omiteți';

  @override
  String get onboardingBack => 'Înapoi';

  @override
  String get onboardingNext => 'Înainte';

  @override
  String get appMenuRename => 'Redenumiți';

  @override
  String get appMenuHide => 'Ascundeți';

  @override
  String get appMenuInfo => 'Informații';

  @override
  String get appMenuUninstall => 'Dezinstalați';

  @override
  String toastRenamed(String oldName, String newName) {
    return '„$oldName” a fost redenumită „$newName”.';
  }

  @override
  String toastNameReset(String name) {
    return 'Nume restabilit: „$name”';
  }

  @override
  String toastAppHidden(String appName) {
    return '$appName este acum ascunsă.';
  }

  @override
  String renameDialogTitle(String appName) {
    return 'Redenumiți „$appName”';
  }

  @override
  String get renameHint => 'Introduceți noul nume';

  @override
  String get renameErrorEmpty => 'Numele nu poate fi gol.';

  @override
  String get renameChange => 'Schimbați';

  @override
  String get todoTitle => 'Sarcini';

  @override
  String get todoClearAll => 'ștergeți tot';

  @override
  String get todoHint => 'Introduceți o sarcină';

  @override
  String get calendarNoEvents => 'fără evenimente';

  @override
  String get alarmDialogTitle => 'Creați o alarmă nouă';

  @override
  String get marsAppsAdd => '+ adăugați';

  @override
  String get marsAppsAddTitle => 'Adăugare după nume de pachet';

  @override
  String marsAppsRemoveTitle(String name) {
    return 'Eliminați „$name”?';
  }

  @override
  String get remove => 'Eliminați';

  @override
  String get add => 'Adăugați';

  @override
  String get marsAppsInvalidPackage => 'Numele pachetului nu este valid.';

  @override
  String get marsAppsAlreadyListed => 'Este deja în listă.';

  @override
  String get marsAppsPlayStore => 'Google Play ↗';

  @override
  String get aboutStory1 =>
      'Acum câțiva ani am citit „Minimalism digital”, de Cal Newport, și am început să mă gândesc la un mod mai liniștit și mai conștient de a folosi un smartphone. Nu puteam trece la un telefon simplu, fără aplicații, dar voiam aceeași simplitate și pe telefonul meu. Așa că am creat lansatorul care îmi lipsea.';

  @override
  String get aboutStory2 =>
      'De atunci îl folosesc zilnic și îl adaptez treptat la viața mea de zi cu zi. În timp, a devenit un ecran de pornire rapid, axat pe esențial, cu mici instrumente bine gândite și comenzi prin gesturi care nu mă încurcă. Scopul nu a fost niciodată să adaug mai multe funcții, ci să-mi fie mai simplu să folosesc telefonul.';

  @override
  String get aboutStory3 =>
      'La început, l-am creat doar pentru mine. Cu timpul, am vrut să împărtășesc și cu alții acest mod de a folosi telefonul. Poate vă va ajuta și pe dvs. să folosiți telefonul mai liniștit și mai conștient. :)';

  @override
  String aboutWeatherAttribution(String source, String license) {
    return 'Date meteo de la $source ($license).';
  }

  @override
  String get aboutLicense => 'licență';

  @override
  String get aboutMars =>
      'Mars — Minimalist And Really Simple. O familie tot mai mare de instrumente mici și discrete, care au la bază o singură idee: fiecare să rezolve bine o problemă, fără să vă acapareze atenția. Fără reclame, fără urmărire, fără mecanisme care să vă țină captivi. Create de o singură persoană, din convingere — instrumente care vă ajută, nu vă manipulează.';

  @override
  String get aboutMoreApps => 'Alte aplicații Mars';

  @override
  String get aboutGetInTouch => 'Scrieți-mi';

  @override
  String get aboutRate => 'Evaluați Mars Launcher';
}
