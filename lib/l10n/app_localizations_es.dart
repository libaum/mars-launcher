// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsCheatSheet => 'Guía de gestos';

  @override
  String get settingsSetDefaultLauncher => 'Elegir app de inicio';

  @override
  String get settingsSectionAppShortcuts => 'Accesos directos';

  @override
  String get settingsAppNumber => 'Número de apps';

  @override
  String get settingsSwipeLeft => 'Desliza a la izquierda';

  @override
  String get settingsSwipeRight => 'Desliza a la derecha';

  @override
  String get settingsClock => 'Reloj';

  @override
  String get settingsWeather => 'Tiempo';

  @override
  String get settingsBattery => 'Batería';

  @override
  String get settingsCalendar => 'Calendario';

  @override
  String get settingsSectionAppearance => 'Apariencia';

  @override
  String get settingsFontSize => 'Tamaño de fuente';

  @override
  String get fontSizeSmall => 'S';

  @override
  String get fontSizeMedium => 'M';

  @override
  String get fontSizeLarge => 'L';

  @override
  String get settingsBackgroundColor => 'Color de fondo';

  @override
  String get settingsSearchColor => 'Color de búsqueda';

  @override
  String get settingsSectionOther => 'Otros';

  @override
  String get settingsKeyboardOnSearch => 'Teclado al buscar';

  @override
  String get settingsHiddenApps => 'Apps ocultas';

  @override
  String get settingsMarsApps => 'Apps de Mars';

  @override
  String get settingsAbout => 'Acerca de';

  @override
  String get notSet => 'Sin asignar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get done => 'Listo';

  @override
  String get reset => 'Restablecer';

  @override
  String get weatherDialogTitle => '¿Activar el tiempo?';

  @override
  String get weatherDialogBody =>
      'Para mostrar la temperatura actual, tu ubicación se envía de forma anónima a Open-Meteo.\n\nEstos datos solo se usan para actualizar el tiempo y nunca se rastrean ni se venden.';

  @override
  String get weatherDialogEnable => 'Activar';

  @override
  String get weatherPermissionRequired =>
      'Se necesita permiso de ubicación para actualizar el tiempo';

  @override
  String get weatherPermissionOpenSettings =>
      'Falta permiso de ubicación. Abriendo ajustes de la app';

  @override
  String get cheatSheetTitle => 'Guía de gestos';

  @override
  String get cheatSectionCore => 'Básicos';

  @override
  String get cheatSectionNavigation => 'Navegación';

  @override
  String get cheatSectionWidgets => 'Widgets';

  @override
  String get cheatTapApp => 'Toca una app';

  @override
  String get cheatOpen => 'Abrir';

  @override
  String get cheatHoldApp => 'Mantén pulsada la app';

  @override
  String get cheatSetApp => 'Elegir una app';

  @override
  String get cheatHoldAnywhere => 'Mantén pulsado el fondo';

  @override
  String get cheatDoubleTap => 'Toca dos veces';

  @override
  String get cheatToggleTheme => 'Cambiar de tema';

  @override
  String get cheatSwipeUp => 'Desliza hacia arriba';

  @override
  String get cheatSearch => 'Buscar';

  @override
  String get cheatSwipeDown => 'Desliza hacia abajo';

  @override
  String cheatQuickApp(int number) {
    return 'App rápida $number';
  }

  @override
  String get cheatTapWidget => 'Toca un widget';

  @override
  String get cheatOpenLinkedApp => 'Abrir la app vinculada';

  @override
  String get cheatHoldClock => 'Mantén pulsado el reloj';

  @override
  String get cheatAlarmMaker => 'Crear una alarma';

  @override
  String get cheatHoldEvent => 'Mantén pulsado el evento';

  @override
  String get cheatTodoList => 'Lista de tareas';

  @override
  String get cheatHoldTemp => 'Mantén pulsada la temp.';

  @override
  String get cheatSunUv => 'Amanecer/atardecer, UV';

  @override
  String get onboardingWelcomeTitle => 'Bienvenido a Mars';

  @override
  String get onboardingWelcomeBody => 'No hay mucho. Esa es la idea.';

  @override
  String get onboardingShortcutsTitle => 'Tus accesos directos';

  @override
  String get onboardingShortcutsBody =>
      '[Mantén pulsado un espacio] para elegir una app. Tócalo para abrirla.';

  @override
  String get onboardingSearchBody =>
      '[Desliza hacia arriba] para buscar otras apps.';

  @override
  String get onboardingSettingsBody =>
      '[Mantén pulsada cualquier zona vacía] para personalizar Mars.';

  @override
  String get onboardingRestTitle => 'El resto lo descubres tú';

  @override
  String get onboardingRestBody =>
      'Widgets, temas y gestos. Descúbrelos a tu ritmo o consulta la [guía de gestos] en Ajustes.';

  @override
  String get onboardingSkip => 'Omitir';

  @override
  String get onboardingBack => 'Atrás';

  @override
  String get onboardingNext => 'Siguiente';

  @override
  String get appMenuRename => 'Cambiar nombre';

  @override
  String get appMenuHide => 'Ocultar';

  @override
  String get appMenuInfo => 'Información de la app';

  @override
  String get appMenuUninstall => 'Desinstalar';

  @override
  String toastRenamed(String oldName, String newName) {
    return 'Se cambió «$oldName» por «$newName».';
  }

  @override
  String toastNameReset(String name) {
    return 'Se restableció el nombre «$name»';
  }

  @override
  String toastAppHidden(String appName) {
    return 'Se ocultó $appName.';
  }

  @override
  String renameDialogTitle(String appName) {
    return 'Cambiar nombre: «$appName»';
  }

  @override
  String get renameHint => 'Escribe el nuevo nombre';

  @override
  String get renameErrorEmpty => 'El nombre no puede estar vacío.';

  @override
  String get renameChange => 'Cambiar';

  @override
  String get todoTitle => 'Tareas';

  @override
  String get todoClearAll => 'borrar todo';

  @override
  String get todoHint => 'Escribe una tarea';

  @override
  String get calendarNoEvents => 'sin eventos';

  @override
  String get alarmDialogTitle => 'Crear una alarma';

  @override
  String get marsAppsAdd => '+ añadir app';

  @override
  String get marsAppsAddTitle => 'Añadir por nombre de paquete';

  @override
  String marsAppsRemoveTitle(String name) {
    return '¿Quitar «$name»?';
  }

  @override
  String get remove => 'Quitar';

  @override
  String get add => 'Añadir';

  @override
  String get marsAppsInvalidPackage => 'El nombre del paquete no es válido.';

  @override
  String get marsAppsAlreadyListed => 'Ya está en la lista.';

  @override
  String get marsAppsPlayStore => 'Google Play ↗';

  @override
  String get aboutStory1 =>
      'Hace unos años leí «Minimalismo digital», de Cal Newport, y empecé a pensar en cómo usar el teléfono con más calma y de forma más consciente. No podía cambiar a un teléfono básico, pero quería que el mío se sintiera así, de modo que creé el lanzador que me faltaba.';

  @override
  String get aboutStory2 =>
      'Desde entonces lo uso a diario y lo voy adaptando a mi vida. Con el tiempo, se convirtió en una pantalla de inicio rápida y sin distracciones, con pequeñas herramientas bien pensadas y gestos que no estorban. El objetivo nunca fue añadir más, sino hacer más sencillo el uso del teléfono.';

  @override
  String get aboutStory3 =>
      'Lo que empezó como una herramienta personal se convirtió en la forma de usar el teléfono que quería compartir con los demás. Quizá también te ayude a usar el tuyo con algo más de calma y de forma más consciente. :)';

  @override
  String aboutWeatherAttribution(String source, String license) {
    return 'Datos del tiempo: $source ($license).';
  }

  @override
  String get aboutLicense => 'licencia';

  @override
  String get aboutMars =>
      'Mars — Minimalist And Really Simple. Una familia de herramientas pequeñas y tranquilas que sigue creciendo en torno a una idea: resolver bien un problema y no competir nunca por tu atención. Sin anuncios, sin rastreo ni nada diseñado para engancharte. Creadas por una sola persona, por convicción: herramientas a tu servicio, no para manipularte.';

  @override
  String get aboutMoreApps => 'Más apps de Mars';

  @override
  String get aboutGetInTouch => 'Contactar';

  @override
  String get aboutRate => 'Valorar Mars Launcher';
}
