// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get settingsTitle => 'Ρυθμίσεις';

  @override
  String get settingsCheatSheet => 'Οδηγός χειρονομιών';

  @override
  String get settingsSetDefaultLauncher => 'Προεπιλεγμένη αρχική οθόνη';

  @override
  String get settingsSectionAppShortcuts => 'Συντομεύσεις εφαρμογών';

  @override
  String get settingsAppNumber => 'Αριθμός συντομεύσεων';

  @override
  String get settingsSwipeLeft => 'Σάρωση αριστερά';

  @override
  String get settingsSwipeRight => 'Σάρωση δεξιά';

  @override
  String get settingsClock => 'Ρολόι';

  @override
  String get settingsWeather => 'Καιρός';

  @override
  String get settingsBattery => 'Μπαταρία';

  @override
  String get settingsCalendar => 'Ημερολόγιο';

  @override
  String get settingsSectionAppearance => 'Εμφάνιση';

  @override
  String get settingsFontSize => 'Μέγεθος γραμματοσειράς';

  @override
  String get fontSizeSmall => 'S';

  @override
  String get fontSizeMedium => 'M';

  @override
  String get fontSizeLarge => 'L';

  @override
  String get settingsBackgroundColor => 'Χρώμα φόντου';

  @override
  String get settingsSearchColor => 'Χρώμα αναζήτησης';

  @override
  String get settingsSectionOther => 'Άλλα';

  @override
  String get settingsKeyboardOnSearch => 'Πληκτρολόγιο αναζήτησης';

  @override
  String get settingsHiddenApps => 'Κρυφές εφαρμογές';

  @override
  String get settingsMarsApps => 'Εφαρμογές Mars';

  @override
  String get settingsAbout => 'Σχετικά';

  @override
  String get notSet => 'Δεν ορίστηκε';

  @override
  String get cancel => 'Ακύρωση';

  @override
  String get done => 'Τέλος';

  @override
  String get reset => 'Επαναφορά';

  @override
  String get weatherDialogTitle => 'Ενεργοποίηση καιρού;';

  @override
  String get weatherDialogBody =>
      'Για να εμφανίζεται η τρέχουσα θερμοκρασία, η τοποθεσία σου στέλνεται ανώνυμα στο Open-Meteo.\n\nΤα δεδομένα χρησιμοποιούνται μόνο για ενημερώσεις καιρού, χωρίς παρακολούθηση ή πώληση.';

  @override
  String get weatherDialogEnable => 'Ενεργοποίηση';

  @override
  String get weatherPermissionRequired =>
      'Απαιτείται άδεια τοποθεσίας για ενημερώσεις καιρού';

  @override
  String get weatherPermissionOpenSettings =>
      'Απαιτείται άδεια τοποθεσίας — άνοιγμα ρυθμίσεων εφαρμογής';

  @override
  String get cheatSheetTitle => 'Οδηγός χειρονομιών';

  @override
  String get cheatSectionCore => 'Βασικά';

  @override
  String get cheatSectionNavigation => 'Πλοήγηση';

  @override
  String get cheatSectionWidgets => 'Γραφικά στοιχεία';

  @override
  String get cheatTapApp => 'Πάτημα εφαρμογής';

  @override
  String get cheatOpen => 'Άνοιγμα';

  @override
  String get cheatHoldApp => 'Παρατεταμένο πάτημα εφαρμογής';

  @override
  String get cheatSetApp => 'Επιλογή εφαρμογής';

  @override
  String get cheatHoldAnywhere => 'Παρατεταμένο πάτημα κενού χώρου';

  @override
  String get cheatDoubleTap => 'Διπλό πάτημα';

  @override
  String get cheatToggleTheme => 'Εναλλαγή θέματος';

  @override
  String get cheatSwipeUp => 'Σάρωση προς τα πάνω';

  @override
  String get cheatSearch => 'Αναζήτηση';

  @override
  String get cheatSwipeDown => 'Σάρωση προς τα κάτω';

  @override
  String cheatQuickApp(int number) {
    return 'Συντόμευση $number';
  }

  @override
  String get cheatTapWidget => 'Πάτημα γραφικού στοιχείου';

  @override
  String get cheatOpenLinkedApp => 'Συνδεδεμένη εφαρμογή';

  @override
  String get cheatHoldClock => 'Παρατεταμένο πάτημα ρολογιού';

  @override
  String get cheatAlarmMaker => 'Νέο ξυπνητήρι';

  @override
  String get cheatHoldEvent => 'Παρατεταμένο πάτημα συμβάντος';

  @override
  String get cheatTodoList => 'Λίστα εκκρεμοτήτων';

  @override
  String get cheatHoldTemp => 'Παρατεταμένο πάτημα θερμοκρασίας';

  @override
  String get cheatSunUv => 'Ανατολή/δύση, UV';

  @override
  String get onboardingWelcomeTitle => 'Καλώς ήρθες στο Mars';

  @override
  String get onboardingWelcomeBody =>
      'Δεν έχει πολλά εδώ. Αυτό είναι το νόημα.';

  @override
  String get onboardingShortcutsTitle => 'Οι συντομεύσεις σου';

  @override
  String get onboardingShortcutsBody =>
      '[Παρατεταμένο πάτημα σε θέση] για να επιλέξεις εφαρμογή. Πάτημα για άνοιγμα.';

  @override
  String get onboardingSearchBody =>
      '[Σάρωσε προς τα πάνω] για να βρεις άλλη εφαρμογή.';

  @override
  String get onboardingSettingsBody =>
      '[Παρατεταμένο πάτημα σε κενό σημείο] για να προσαρμόσεις το Mars.';

  @override
  String get onboardingRestTitle => 'Ανακάλυψε τα υπόλοιπα';

  @override
  String get onboardingRestBody =>
      'Γραφικά στοιχεία, θέματα, χειρονομίες. Ανακάλυψέ τα στην πορεία ή πήγαινε στις Ρυθμίσεις → [Οδηγός χειρονομιών].';

  @override
  String get onboardingSkip => 'Παράλειψη';

  @override
  String get onboardingBack => 'Πίσω';

  @override
  String get onboardingNext => 'Επόμενο';

  @override
  String get appMenuRename => 'Μετονομασία';

  @override
  String get appMenuHide => 'Απόκρυψη';

  @override
  String get appMenuInfo => 'Πληροφορίες';

  @override
  String get appMenuUninstall => 'Απεγκατάσταση';

  @override
  String toastRenamed(String oldName, String newName) {
    return 'Το «$oldName» μετονομάστηκε σε «$newName».';
  }

  @override
  String toastNameReset(String name) {
    return 'Το όνομα επανήλθε σε «$name»';
  }

  @override
  String toastAppHidden(String appName) {
    return 'Η εφαρμογή $appName κρύφτηκε.';
  }

  @override
  String renameDialogTitle(String appName) {
    return 'Μετονομασία «$appName»';
  }

  @override
  String get renameHint => 'Εισαγωγή νέου ονόματος';

  @override
  String get renameErrorEmpty => 'Το όνομα δεν μπορεί να είναι κενό.';

  @override
  String get renameChange => 'Αλλαγή';

  @override
  String get todoTitle => 'Εκκρεμότητες';

  @override
  String get todoClearAll => 'διαγραφή όλων';

  @override
  String get todoHint => 'Νέα εκκρεμότητα';

  @override
  String get calendarNoEvents => 'χωρίς συμβάντα';

  @override
  String get alarmDialogTitle => 'Νέο ξυπνητήρι';

  @override
  String get marsAppsAdd => '+ προσθήκη';

  @override
  String get marsAppsAddTitle => 'Προσθήκη με όνομα πακέτου';

  @override
  String marsAppsRemoveTitle(String name) {
    return 'Αφαίρεση «$name»;';
  }

  @override
  String get remove => 'Αφαίρεση';

  @override
  String get add => 'Προσθήκη';

  @override
  String get marsAppsInvalidPackage => 'Μη έγκυρο όνομα πακέτου.';

  @override
  String get marsAppsAlreadyListed => 'Υπάρχει ήδη στη λίστα.';

  @override
  String get marsAppsPlayStore => 'Google Play ↗';

  @override
  String get aboutStory1 =>
      'Πριν από λίγα χρόνια, διάβασα το «Ψηφιακός μινιμαλισμός» του Cal Newport κι άρχισα να σκέφτομαι πώς θα μπορούσε η χρήση ενός smartphone να γίνει πιο ήρεμη και συνειδητή. Δεν μπορούσα να περάσω σε ένα απλό τηλέφωνο χωρίς εφαρμογές, αλλά ήθελα το δικό μου να δίνει αυτή την αίσθηση. Έτσι έφτιαξα την αρχική οθόνη που μου έλειπε.';

  @override
  String get aboutStory2 =>
      'Από τότε τη χρησιμοποιώ κάθε μέρα και τη φέρνω σιγά σιγά στα μέτρα της καθημερινότητάς μου. Με τον καιρό έγινε μια γρήγορη αρχική οθόνη, εστιασμένη στα ουσιώδη, με μικρά, προσεγμένα εργαλεία και χειρισμό με χειρονομίες, χωρίς περιττούς περισπασμούς. Ο στόχος δεν ήταν ποτέ να προσθέτω όλο και περισσότερα, αλλά να κάνω πιο απλή τη χρήση του τηλεφώνου μου.';

  @override
  String get aboutStory3 =>
      'Ξεκίνησε ως προσωπικό εργαλείο. Στην πορεία θέλησα να μοιραστώ με άλλους αυτόν τον τρόπο χρήσης του τηλεφώνου. Ίσως κάνει και τη χρήση του δικού σου λίγο πιο ήρεμη και συνειδητή. :)';

  @override
  String aboutWeatherAttribution(String source, String license) {
    return 'Δεδομένα καιρού από $source ($license).';
  }

  @override
  String get aboutLicense => 'άδεια χρήσης';

  @override
  String get aboutMars =>
      'Mars — Minimalist And Really Simple. Μια οικογένεια μικρών, διακριτικών εργαλείων που μεγαλώνει γύρω από μία ιδέα: να λύνουν καλά ένα πρόβλημα και να μη διεκδικούν ποτέ την προσοχή σου. Χωρίς διαφημίσεις, χωρίς παρακολούθηση, χωρίς τίποτα σχεδιασμένο να σε εθίζει. Φτιαγμένα από έναν άνθρωπο, με πίστη σε αυτή την ιδέα — εργαλεία που σε εξυπηρετούν, όχι που σε χειραγωγούν.';

  @override
  String get aboutMoreApps => 'Άλλες εφαρμογές Mars';

  @override
  String get aboutGetInTouch => 'Επικοινωνία';

  @override
  String get aboutRate => 'Αξιολόγηση Mars Launcher';
}
