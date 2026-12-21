// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get settingsCheatSheet => 'Elenco dei gesti';

  @override
  String get settingsSetDefaultLauncher => 'Imposta launcher predefinito';

  @override
  String get settingsSectionAppShortcuts => 'App nella schermata Home';

  @override
  String get settingsAppNumber => 'Numero di app';

  @override
  String get settingsSwipeLeft => 'Scorri a sinistra';

  @override
  String get settingsSwipeRight => 'Scorri a destra';

  @override
  String get settingsClock => 'Orologio';

  @override
  String get settingsWeather => 'Meteo';

  @override
  String get settingsBattery => 'Batteria';

  @override
  String get settingsCalendar => 'Calendario';

  @override
  String get settingsSectionAppearance => 'Aspetto';

  @override
  String get settingsFontSize => 'Dimensione carattere';

  @override
  String get fontSizeSmall => 'S';

  @override
  String get fontSizeMedium => 'M';

  @override
  String get fontSizeLarge => 'L';

  @override
  String get settingsBackgroundColor => 'Colore di sfondo';

  @override
  String get settingsSearchColor => 'Colore della ricerca';

  @override
  String get settingsSectionOther => 'Altro';

  @override
  String get settingsKeyboardOnSearch => 'Tastiera nella ricerca';

  @override
  String get settingsHiddenApps => 'App nascoste';

  @override
  String get settingsMarsApps => 'App Mars';

  @override
  String get settingsAbout => 'Informazioni';

  @override
  String get notSet => 'Non impostata';

  @override
  String get cancel => 'Annulla';

  @override
  String get done => 'Fine';

  @override
  String get reset => 'Reimposta';

  @override
  String get weatherDialogTitle => 'Attivare il meteo?';

  @override
  String get weatherDialogBody =>
      'Per mostrare la temperatura attuale, la tua posizione viene inviata in forma anonima a Open-Meteo.\n\nQuesti dati vengono usati solo per aggiornare il meteo e non vengono mai tracciati né venduti.';

  @override
  String get weatherDialogEnable => 'Attiva';

  @override
  String get weatherPermissionRequired =>
      'Per gli aggiornamenti meteo serve l’accesso alla posizione';

  @override
  String get weatherPermissionOpenSettings =>
      'Serve l’accesso alla posizione — apro Impostazioni app';

  @override
  String get cheatSheetTitle => 'Elenco dei gesti';

  @override
  String get cheatSectionCore => 'Base';

  @override
  String get cheatSectionNavigation => 'Navigazione';

  @override
  String get cheatSectionWidgets => 'Widget';

  @override
  String get cheatTapApp => 'Tocca un’app';

  @override
  String get cheatOpen => 'Apri';

  @override
  String get cheatHoldApp => 'Tieni premuta l’app';

  @override
  String get cheatSetApp => 'Imposta l’app';

  @override
  String get cheatHoldAnywhere => 'Tieni premuto sul vuoto';

  @override
  String get cheatDoubleTap => 'Tocca due volte';

  @override
  String get cheatToggleTheme => 'Cambia tema';

  @override
  String get cheatSwipeUp => 'Scorri verso l’alto';

  @override
  String get cheatSearch => 'Ricerca app';

  @override
  String get cheatSwipeDown => 'Scorri verso il basso';

  @override
  String cheatQuickApp(int number) {
    return 'App rapida $number';
  }

  @override
  String get cheatTapWidget => 'Tocca un widget';

  @override
  String get cheatOpenLinkedApp => 'Apri l’app collegata';

  @override
  String get cheatHoldClock => 'Tieni premuto l’orologio';

  @override
  String get cheatAlarmMaker => 'Crea sveglia';

  @override
  String get cheatHoldEvent => 'Tieni premuto l’evento';

  @override
  String get cheatTodoList => 'Elenco attività';

  @override
  String get cheatHoldTemp => 'Tieni premuta la temp.';

  @override
  String get cheatSunUv => 'Alba/tramonto, UV';

  @override
  String get onboardingWelcomeTitle => 'Benvenuto in Mars';

  @override
  String get onboardingWelcomeBody =>
      'Non c’è molto. È proprio questo il punto.';

  @override
  String get onboardingShortcutsTitle => 'Le tue app';

  @override
  String get onboardingShortcutsBody =>
      '[Tieni premuto uno spazio] per scegliere un’app. Tocca per aprirla.';

  @override
  String get onboardingSearchBody =>
      '[Scorri verso l’alto] per trovare altre app.';

  @override
  String get onboardingSettingsBody =>
      '[Tocca e tieni premuto su uno spazio vuoto] per personalizzare Mars.';

  @override
  String get onboardingRestTitle => 'Il resto è tuo';

  @override
  String get onboardingRestBody =>
      'Widget, temi, gesti. Scoprili man mano oppure consulta [l’elenco dei gesti] nelle impostazioni.';

  @override
  String get onboardingSkip => 'Salta';

  @override
  String get onboardingBack => 'Indietro';

  @override
  String get onboardingNext => 'Avanti';

  @override
  String get appMenuRename => 'Rinomina';

  @override
  String get appMenuHide => 'Nascondi';

  @override
  String get appMenuInfo => 'Informazioni app';

  @override
  String get appMenuUninstall => 'Disinstalla';

  @override
  String toastRenamed(String oldName, String newName) {
    return 'Rinominata «$oldName» in «$newName».';
  }

  @override
  String toastNameReset(String name) {
    return 'Nome ripristinato a «$name»';
  }

  @override
  String toastAppHidden(String appName) {
    return 'Ora $appName è nascosta.';
  }

  @override
  String renameDialogTitle(String appName) {
    return 'Rinomina «$appName»';
  }

  @override
  String get renameHint => 'Inserisci un nuovo nome';

  @override
  String get renameErrorEmpty => 'Il nome non può essere vuoto.';

  @override
  String get renameChange => 'Cambia';

  @override
  String get todoTitle => 'Attività';

  @override
  String get todoClearAll => 'cancella tutto';

  @override
  String get todoHint => 'Inserisci un’attività';

  @override
  String get calendarNoEvents => 'nessun evento';

  @override
  String get alarmDialogTitle => 'Crea una nuova sveglia';

  @override
  String get marsAppsAdd => '+ aggiungi app';

  @override
  String get marsAppsAddTitle => 'Aggiungi con il nome pacchetto';

  @override
  String marsAppsRemoveTitle(String name) {
    return 'Rimuovere «$name»?';
  }

  @override
  String get remove => 'Rimuovi';

  @override
  String get add => 'Aggiungi';

  @override
  String get marsAppsInvalidPackage => 'Nome pacchetto non valido.';

  @override
  String get marsAppsAlreadyListed => 'Già nell’elenco.';

  @override
  String get marsAppsPlayStore => 'Google Play ↗';

  @override
  String get aboutStory1 =>
      'Qualche anno fa ho letto «Minimalismo digitale» di Cal Newport e ho iniziato a pensare a come uno smartphone potesse invitare a un uso più calmo e consapevole. Non potevo passare a un telefono semplice, senza app, ma volevo che il mio desse quella sensazione, così ho creato il launcher che mi mancava.';

  @override
  String get aboutStory2 =>
      'Da allora lo uso ogni giorno, adattandolo gradualmente alla mia vita reale. Col tempo è diventato una schermata Home veloce e senza distrazioni, con piccoli strumenti ben pensati e interazioni basate sui gesti che non intralciano. L’obiettivo non è mai stato aggiungere altro, ma rendere più semplice usare il telefono.';

  @override
  String get aboutStory3 =>
      'Quello che era iniziato come uno strumento personale è diventata l’esperienza d’uso del telefono che volevo condividere con altri. Forse può aiutarti a usare il tuo telefono in modo un po’ più calmo e consapevole. :)';

  @override
  String aboutWeatherAttribution(String source, String license) {
    return 'Dati meteo forniti da $source ($license).';
  }

  @override
  String get aboutLicense => 'licenza';

  @override
  String get aboutMars =>
      'Mars — Minimalist And Really Simple. Una famiglia in crescita di piccoli strumenti tranquilli, costruiti attorno a un\'idea: risolvere bene un problema alla volta, senza mai contendersi la tua attenzione. Niente pubblicità, niente tracciamento, nulla pensato per creare dipendenza. Creati da una sola persona, per convinzione: strumenti che lavorano per te, non contro di te.';

  @override
  String get aboutMoreApps => 'Altre app Mars';

  @override
  String get aboutGetInTouch => 'Contattami';

  @override
  String get aboutRate => 'Valuta Mars Launcher';
}
