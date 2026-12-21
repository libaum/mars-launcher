// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get settingsTitle => 'Asetukset';

  @override
  String get settingsCheatSheet => 'Eleohje';

  @override
  String get settingsSetDefaultLauncher => 'Oletusaloitusnäyttö';

  @override
  String get settingsSectionAppShortcuts => 'Sovellusten pikakuvakkeet';

  @override
  String get settingsAppNumber => 'Pikakuvakkeiden määrä';

  @override
  String get settingsSwipeLeft => 'Pyyhkäise vasemmalle';

  @override
  String get settingsSwipeRight => 'Pyyhkäise oikealle';

  @override
  String get settingsClock => 'Kello';

  @override
  String get settingsWeather => 'Sää';

  @override
  String get settingsBattery => 'Akku';

  @override
  String get settingsCalendar => 'Kalenteri';

  @override
  String get settingsSectionAppearance => 'Ulkoasu';

  @override
  String get settingsFontSize => 'Fonttikoko';

  @override
  String get fontSizeSmall => 'S';

  @override
  String get fontSizeMedium => 'M';

  @override
  String get fontSizeLarge => 'L';

  @override
  String get settingsBackgroundColor => 'Taustaväri';

  @override
  String get settingsSearchColor => 'Hakutekstin väri';

  @override
  String get settingsSectionOther => 'Muut';

  @override
  String get settingsKeyboardOnSearch => 'Avaa näppäimistö haussa';

  @override
  String get settingsHiddenApps => 'Piilotetut sovellukset';

  @override
  String get settingsMarsApps => 'Mars-sovellukset';

  @override
  String get settingsAbout => 'Tietoja';

  @override
  String get notSet => 'Ei valittu';

  @override
  String get cancel => 'Peruuta';

  @override
  String get done => 'Valmis';

  @override
  String get reset => 'Palauta';

  @override
  String get weatherDialogTitle => 'Otetaanko sää käyttöön?';

  @override
  String get weatherDialogBody =>
      'Nykyisen lämpötilan näyttämiseksi sijaintisi lähetetään nimettömästi Open-Meteo-palveluun.\n\nTietoja käytetään vain säätietojen päivittämiseen, eikä niitä koskaan seurata tai myydä.';

  @override
  String get weatherDialogEnable => 'Ota käyttöön';

  @override
  String get weatherPermissionRequired =>
      'Säätietojen päivittäminen vaatii sijaintiluvan';

  @override
  String get weatherPermissionOpenSettings =>
      'Sijaintilupa tarvitaan – avataan sovelluksen asetukset';

  @override
  String get cheatSheetTitle => 'Eleohje';

  @override
  String get cheatSectionCore => 'Perustoiminnot';

  @override
  String get cheatSectionNavigation => 'Liikkuminen';

  @override
  String get cheatSectionWidgets => 'Widgetit';

  @override
  String get cheatTapApp => 'Napauta sovellusta';

  @override
  String get cheatOpen => 'Avaa';

  @override
  String get cheatHoldApp => 'Paina pitkään sovellusta';

  @override
  String get cheatSetApp => 'Valitse sovellus';

  @override
  String get cheatHoldAnywhere => 'Paina pitkään tyhjää';

  @override
  String get cheatDoubleTap => 'Kaksoisnapauta';

  @override
  String get cheatToggleTheme => 'Vaihda teemaa';

  @override
  String get cheatSwipeUp => 'Pyyhkäise ylös';

  @override
  String get cheatSearch => 'Haku';

  @override
  String get cheatSwipeDown => 'Pyyhkäise alas';

  @override
  String cheatQuickApp(int number) {
    return 'Pikavalinta $number';
  }

  @override
  String get cheatTapWidget => 'Napauta widgetiä';

  @override
  String get cheatOpenLinkedApp => 'Avaa liitetty sovellus';

  @override
  String get cheatHoldClock => 'Paina pitkään kelloa';

  @override
  String get cheatAlarmMaker => 'Aseta herätys';

  @override
  String get cheatHoldEvent => 'Paina pitkään tapahtumaa';

  @override
  String get cheatTodoList => 'Tehtävälista';

  @override
  String get cheatHoldTemp => 'Paina pitkään lämpötilaa';

  @override
  String get cheatSunUv => 'Nousu/lasku, UV';

  @override
  String get onboardingWelcomeTitle => 'Tervetuloa Marsiin';

  @override
  String get onboardingWelcomeBody =>
      'Täällä ei ole paljon mitään. Se on tarkoituskin.';

  @override
  String get onboardingShortcutsTitle => 'Pikakuvakkeesi';

  @override
  String get onboardingShortcutsBody =>
      '[Paina paikkaa pitkään] ja valitse sovellus. Avaa se napauttamalla.';

  @override
  String get onboardingSearchBody =>
      '[Pyyhkäise ylös], niin löydät muut sovellukset.';

  @override
  String get onboardingSettingsBody =>
      '[Paina tyhjää kohtaa pitkään] ja muokkaa Mars mieleiseksesi.';

  @override
  String get onboardingRestTitle => 'Loput löydät itse';

  @override
  String get onboardingRestBody =>
      'Widgetit, teemat, eleet. Tutustu niihin käytön myötä tai avaa asetuksista [eleohje].';

  @override
  String get onboardingSkip => 'Ohita';

  @override
  String get onboardingBack => 'Takaisin';

  @override
  String get onboardingNext => 'Seuraava';

  @override
  String get appMenuRename => 'Nimeä uudelleen';

  @override
  String get appMenuHide => 'Piilota';

  @override
  String get appMenuInfo => 'Sovelluksen tiedot';

  @override
  String get appMenuUninstall => 'Poista asennus';

  @override
  String toastRenamed(String oldName, String newName) {
    return '„$oldName“ on nyt „$newName“.';
  }

  @override
  String toastNameReset(String name) {
    return 'Nimeksi palautettu „$name“';
  }

  @override
  String toastAppHidden(String appName) {
    return '$appName on nyt piilotettu.';
  }

  @override
  String renameDialogTitle(String appName) {
    return 'Nimeä „$appName“ uudelleen';
  }

  @override
  String get renameHint => 'Kirjoita uusi nimi';

  @override
  String get renameErrorEmpty => 'Nimi ei voi olla tyhjä.';

  @override
  String get renameChange => 'Vaihda';

  @override
  String get todoTitle => 'Tehtävälista';

  @override
  String get todoClearAll => 'tyhjennä kaikki';

  @override
  String get todoHint => 'Kirjoita tehtävä';

  @override
  String get calendarNoEvents => 'ei tapahtumia';

  @override
  String get alarmDialogTitle => 'Luo uusi herätys';

  @override
  String get marsAppsAdd => '+ lisää sovellus';

  @override
  String get marsAppsAddTitle => 'Lisää pakettinimellä';

  @override
  String marsAppsRemoveTitle(String name) {
    return 'Poistetaanko „$name“?';
  }

  @override
  String get remove => 'Poista';

  @override
  String get add => 'Lisää';

  @override
  String get marsAppsInvalidPackage => 'Virheellinen pakettinimi.';

  @override
  String get marsAppsAlreadyListed => 'Sovellus on jo listalla.';

  @override
  String get marsAppsPlayStore => 'Google Play ↗';

  @override
  String get aboutStory1 =>
      'Muutama vuosi sitten luin Cal Newportin kirjan Digital Minimalism. Aloin miettiä, miten älypuhelimen käyttö voisi olla rauhallisempaa ja harkitumpaa. En voinut vaihtaa peruspuhelimeen, mutta halusin oman puhelimeni tuntuvan yhtä yksinkertaiselta. Niinpä tein kaipaamani käynnistysohjelman.';

  @override
  String get aboutStory2 =>
      'Olen käyttänyt sitä siitä lähtien joka päivä ja muokannut sitä vähitellen omaan arkeeni sopivaksi. Ajan myötä siitä tuli nopea ja selkeä aloitusnäyttö, jonka pienet, harkitut työkalut ja eleet eivät vie turhaa huomiota. Tarkoitus ei koskaan ollut lisätä toimintoja vaan tehdä puhelimen käytöstä yksinkertaisempaa.';

  @override
  String get aboutStory3 =>
      'Omasta työkalusta tuli tapa käyttää puhelinta, jonka halusin jakaa muidenkin kanssa. Ehkä se auttaa sinuakin käyttämään puhelintasi hieman rauhallisemmin ja harkitummin. :)';

  @override
  String aboutWeatherAttribution(String source, String license) {
    return 'Säätiedot: $source ($license).';
  }

  @override
  String get aboutLicense => 'lisenssi';

  @override
  String get aboutMars =>
      'Mars — Minimalist And Really Simple. Kasvava joukko pieniä, rauhallisia työkaluja, joilla on yksi yhteinen ajatus: ratkaista yksi ongelma hyvin, kilpailematta huomiostasi. Ei mainoksia, ei seurantaa eikä mitään, minkä tarkoitus olisi pitää sinut koukussa. Yksi ihminen on tehnyt nämä työkalut vakaumuksesta: niiden kuuluu palvella sinua, ei manipuloida sinua.';

  @override
  String get aboutMoreApps => 'Lisää Mars-sovelluksia';

  @override
  String get aboutGetInTouch => 'Ota yhteyttä';

  @override
  String get aboutRate => 'Arvioi Mars Launcher';
}
