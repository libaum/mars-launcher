// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get settingsCheatSheet => 'Liste des gestes';

  @override
  String get settingsSetDefaultLauncher => 'Appli d’accueil par défaut';

  @override
  String get settingsSectionAppShortcuts => 'Raccourcis d’applis';

  @override
  String get settingsAppNumber => 'Nombre de raccourcis';

  @override
  String get settingsSwipeLeft => 'Glisser vers la gauche';

  @override
  String get settingsSwipeRight => 'Glisser vers la droite';

  @override
  String get settingsClock => 'Horloge';

  @override
  String get settingsWeather => 'Météo';

  @override
  String get settingsBattery => 'Batterie';

  @override
  String get settingsCalendar => 'Calendrier';

  @override
  String get settingsSectionAppearance => 'Apparence';

  @override
  String get settingsFontSize => 'Taille de police';

  @override
  String get fontSizeSmall => 'S';

  @override
  String get fontSizeMedium => 'M';

  @override
  String get fontSizeLarge => 'L';

  @override
  String get settingsBackgroundColor => 'Couleur d’arrière-plan';

  @override
  String get settingsSearchColor => 'Couleur de la recherche';

  @override
  String get settingsSectionOther => 'Autres';

  @override
  String get settingsKeyboardOnSearch => 'Clavier pour la recherche';

  @override
  String get settingsHiddenApps => 'Applis masquées';

  @override
  String get settingsMarsApps => 'Applis Mars';

  @override
  String get settingsAbout => 'À propos';

  @override
  String get notSet => 'Non défini';

  @override
  String get cancel => 'Annuler';

  @override
  String get done => 'Terminé';

  @override
  String get reset => 'Rétablir';

  @override
  String get weatherDialogTitle => 'Activer la météo ?';

  @override
  String get weatherDialogBody =>
      'Pour afficher la température actuelle, votre position est transmise de façon anonyme à Open-Meteo.\n\nCes données servent uniquement à actualiser la météo. Elles ne font l’objet d’aucun suivi et ne sont jamais vendues.';

  @override
  String get weatherDialogEnable => 'Activer';

  @override
  String get weatherPermissionRequired =>
      'Autorisation de localisation requise pour actualiser la météo';

  @override
  String get weatherPermissionOpenSettings =>
      'Autorisation requise — ouverture des paramètres de l’appli';

  @override
  String get cheatSheetTitle => 'Liste des gestes';

  @override
  String get cheatSectionCore => 'Gestes de base';

  @override
  String get cheatSectionNavigation => 'Navigation';

  @override
  String get cheatSectionWidgets => 'Widgets';

  @override
  String get cheatTapApp => 'Appui sur une appli';

  @override
  String get cheatOpen => 'Ouvrir';

  @override
  String get cheatHoldApp => 'Appui long sur l\'appli';

  @override
  String get cheatSetApp => 'Choisir une appli';

  @override
  String get cheatHoldAnywhere => 'Appui long dans le vide';

  @override
  String get cheatDoubleTap => 'Appuyer deux fois';

  @override
  String get cheatToggleTheme => 'Changer de thème';

  @override
  String get cheatSwipeUp => 'Glisser vers le haut';

  @override
  String get cheatSearch => 'Recherche';

  @override
  String get cheatSwipeDown => 'Glisser vers le bas';

  @override
  String cheatQuickApp(int number) {
    return 'Appli rapide $number';
  }

  @override
  String get cheatTapWidget => 'Appui sur un widget';

  @override
  String get cheatOpenLinkedApp => 'Ouvrir l\'appli associée';

  @override
  String get cheatHoldClock => 'Appui long sur l\'horloge';

  @override
  String get cheatAlarmMaker => 'Créer un réveil';

  @override
  String get cheatHoldEvent => 'Appui long sur l\'événement';

  @override
  String get cheatTodoList => 'Liste de tâches';

  @override
  String get cheatHoldTemp => 'Appui long sur la température';

  @override
  String get cheatSunUv => 'Lever/coucher, UV';

  @override
  String get onboardingWelcomeTitle => 'Bienvenue sur Mars';

  @override
  String get onboardingWelcomeBody => 'Pas grand-chose ici. C’est voulu.';

  @override
  String get onboardingShortcutsTitle => 'Vos raccourcis';

  @override
  String get onboardingShortcutsBody =>
      '[Appui long sur un emplacement] pour choisir une appli. Appuyez pour l’ouvrir.';

  @override
  String get onboardingSearchBody =>
      '[Glisser vers le haut] pour trouver une autre appli.';

  @override
  String get onboardingSettingsBody =>
      '[Appui long sur un espace vide] pour personnaliser Mars.';

  @override
  String get onboardingRestTitle => 'À vous de découvrir';

  @override
  String get onboardingRestBody =>
      'Widgets, thèmes, gestes. Découvrez-les au fil du temps ou consultez la [liste des gestes] dans les paramètres.';

  @override
  String get onboardingSkip => 'Passer';

  @override
  String get onboardingBack => 'Retour';

  @override
  String get onboardingNext => 'Suivant';

  @override
  String get appMenuRename => 'Renommer';

  @override
  String get appMenuHide => 'Masquer';

  @override
  String get appMenuInfo => 'Infos sur l’appli';

  @override
  String get appMenuUninstall => 'Désinstaller';

  @override
  String toastRenamed(String oldName, String newName) {
    return '« $oldName » a été renommée « $newName ».';
  }

  @override
  String toastNameReset(String name) {
    return 'Nom rétabli : « $name »';
  }

  @override
  String toastAppHidden(String appName) {
    return '$appName est maintenant masquée.';
  }

  @override
  String renameDialogTitle(String appName) {
    return 'Renommer « $appName »';
  }

  @override
  String get renameHint => 'Saisir un nouveau nom';

  @override
  String get renameErrorEmpty => 'Le nom ne peut pas être vide.';

  @override
  String get renameChange => 'Modifier';

  @override
  String get todoTitle => 'Tâches';

  @override
  String get todoClearAll => 'tout effacer';

  @override
  String get todoHint => 'Nouvelle tâche';

  @override
  String get calendarNoEvents => 'rien de prévu';

  @override
  String get alarmDialogTitle => 'Créer un réveil';

  @override
  String get marsAppsAdd => '+ ajouter une appli';

  @override
  String get marsAppsAddTitle => 'Ajouter via le nom du package';

  @override
  String marsAppsRemoveTitle(String name) {
    return 'Retirer « $name » ?';
  }

  @override
  String get remove => 'Retirer';

  @override
  String get add => 'Ajouter';

  @override
  String get marsAppsInvalidPackage => 'Nom de package non valide.';

  @override
  String get marsAppsAlreadyListed => 'Déjà dans la liste.';

  @override
  String get marsAppsPlayStore => 'Google Play ↗';

  @override
  String get aboutStory1 =>
      'Il y a quelques années, j’ai lu « Minimalisme numérique » de Cal Newport et commencé à réfléchir à la façon de rendre l’utilisation d’un smartphone plus sereine et plus réfléchie. Je ne pouvais pas passer à un téléphone basique, mais je voulais retrouver cette simplicité sur le mien. J’ai donc créé le lanceur qui me manquait.';

  @override
  String get aboutStory2 =>
      'Depuis, je m’en sers tous les jours et je l’adapte peu à peu à mon quotidien. Au fil du temps, il est devenu un écran d’accueil rapide et sans distractions, avec de petits outils bien pensés et des commandes par gestes qui se font oublier. Le but n’a jamais été d’en ajouter toujours plus, mais de simplifier l’usage de mon téléphone.';

  @override
  String get aboutStory3 =>
      'Ce qui n’était au départ qu’un outil personnel est devenu une façon d’utiliser son téléphone que j’ai eu envie de partager avec d’autres. Peut-être rendra-t-il aussi l’utilisation de votre téléphone un peu plus sereine et plus réfléchie. :)';

  @override
  String aboutWeatherAttribution(String source, String license) {
    return 'Données météo fournies par $source ($license).';
  }

  @override
  String get aboutLicense => 'licence';

  @override
  String get aboutMars =>
      'Mars — Minimalist And Really Simple. Une famille de petits outils sobres qui s’agrandit autour d’une même idée : bien résoudre un problème, sans jamais chercher à capter votre attention. Pas de publicité, pas de suivi, rien de conçu pour vous retenir. Des outils créés par une seule personne, par conviction, pour vous servir, pas pour vous manipuler.';

  @override
  String get aboutMoreApps => 'Autres applis Mars';

  @override
  String get aboutGetInTouch => 'Me contacter';

  @override
  String get aboutRate => 'Noter Mars Launcher';
}
