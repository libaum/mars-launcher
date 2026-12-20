// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get settingsTitle => 'Налаштування';

  @override
  String get settingsCheatSheet => 'Список жестів';

  @override
  String get settingsSetDefaultLauncher => 'Лаунчер за умовчанням';

  @override
  String get settingsSectionAppShortcuts => 'Ярлики додатків';

  @override
  String get settingsAppNumber => 'Кількість ярликів';

  @override
  String get settingsSwipeLeft => 'Проведіть ліворуч';

  @override
  String get settingsSwipeRight => 'Проведіть праворуч';

  @override
  String get settingsClock => 'Годинник';

  @override
  String get settingsWeather => 'Погода';

  @override
  String get settingsBattery => 'Батарея';

  @override
  String get settingsCalendar => 'Календар';

  @override
  String get settingsSectionAppearance => 'Вигляд';

  @override
  String get settingsFontSize => 'Розмір шрифту';

  @override
  String get fontSizeSmall => 'S';

  @override
  String get fontSizeMedium => 'M';

  @override
  String get fontSizeLarge => 'L';

  @override
  String get settingsBackgroundColor => 'Колір фону';

  @override
  String get settingsSearchColor => 'Колір тексту пошуку';

  @override
  String get settingsSectionOther => 'Інше';

  @override
  String get settingsKeyboardOnSearch => 'Клавіатура для пошуку';

  @override
  String get settingsHiddenApps => 'Приховані додатки';

  @override
  String get settingsMarsApps => 'Додатки Mars';

  @override
  String get settingsAbout => 'Про додаток';

  @override
  String get notSet => 'Не вибрано';

  @override
  String get cancel => 'Скасувати';

  @override
  String get done => 'Готово';

  @override
  String get reset => 'Скинути';

  @override
  String get weatherDialogTitle => 'Увімкнути погоду?';

  @override
  String get weatherDialogBody =>
      'Щоб показувати поточну температуру, ваше місцезнаходження анонімно передається Open-Meteo.\n\nЦі дані використовуються лише для оновлення погоди. Ми не відстежуємо їх і не продаємо.';

  @override
  String get weatherDialogEnable => 'Увімкнути';

  @override
  String get weatherPermissionRequired =>
      'Для оновлення погоди потрібен доступ до місцезнаходження';

  @override
  String get weatherPermissionOpenSettings =>
      'Потрібен доступ до місцезнаходження — відкриваємо налаштування';

  @override
  String get cheatSheetTitle => 'Список жестів';

  @override
  String get cheatSectionCore => 'Основне';

  @override
  String get cheatSectionNavigation => 'Навігація';

  @override
  String get cheatSectionWidgets => 'Віджети';

  @override
  String get cheatTapApp => 'Торкніться додатка';

  @override
  String get cheatOpen => 'Відкриється додаток';

  @override
  String get cheatHoldApp => 'Утримуйте додаток';

  @override
  String get cheatSetApp => 'Вибрати додаток';

  @override
  String get cheatHoldAnywhere => 'Утримуйте вільне місце';

  @override
  String get cheatDoubleTap => 'Двічі торкніться';

  @override
  String get cheatToggleTheme => 'Змінити тему';

  @override
  String get cheatSwipeUp => 'Проведіть угору';

  @override
  String get cheatSearch => 'Пошук додатків';

  @override
  String get cheatSwipeDown => 'Проведіть вниз';

  @override
  String cheatQuickApp(int number) {
    return 'Швидкий доступ $number';
  }

  @override
  String get cheatTapWidget => 'Торкніться віджета';

  @override
  String get cheatOpenLinkedApp => 'Відкриється додаток';

  @override
  String get cheatHoldClock => 'Утримуйте годинник';

  @override
  String get cheatAlarmMaker => 'Створити будильник';

  @override
  String get cheatHoldEvent => 'Утримуйте подію';

  @override
  String get cheatTodoList => 'Список справ';

  @override
  String get cheatHoldTemp => 'Утримуйте температуру';

  @override
  String get cheatSunUv => 'Схід/захід сонця, UV';

  @override
  String get onboardingWelcomeTitle => 'Вітаємо в Mars';

  @override
  String get onboardingWelcomeBody => 'Тут майже нічого немає. У цьому й суть.';

  @override
  String get onboardingShortcutsTitle => 'Твої ярлики';

  @override
  String get onboardingShortcutsBody =>
      '[Утримуй місце], щоб вибрати додаток. Торкнися, щоб відкрити.';

  @override
  String get onboardingSearchBody =>
      '[Проведи угору], щоб знайти будь-який інший додаток.';

  @override
  String get onboardingSettingsBody =>
      '[Утримуй будь-яке вільне місце], щоб налаштувати Mars під себе.';

  @override
  String get onboardingRestTitle => 'Решта — за тобою';

  @override
  String get onboardingRestBody =>
      'Віджети, теми, жести. Знайомся з ними поступово або зазирни в [список жестів] у налаштуваннях.';

  @override
  String get onboardingSkip => 'Пропустити';

  @override
  String get onboardingBack => 'Назад';

  @override
  String get onboardingNext => 'Далі';

  @override
  String get appMenuRename => 'Перейменувати';

  @override
  String get appMenuHide => 'Приховати';

  @override
  String get appMenuInfo => 'Інформація про додаток';

  @override
  String get appMenuUninstall => 'Видалити додаток';

  @override
  String toastRenamed(String oldName, String newName) {
    return '„$oldName“ перейменовано на „$newName“.';
  }

  @override
  String toastNameReset(String name) {
    return 'Відновлено початкову назву „$name“';
  }

  @override
  String toastAppHidden(String appName) {
    return '$appName приховано.';
  }

  @override
  String renameDialogTitle(String appName) {
    return 'Перейменувати „$appName“';
  }

  @override
  String get renameHint => 'Введи нову назву';

  @override
  String get renameErrorEmpty => 'Назва не може бути порожньою.';

  @override
  String get renameChange => 'Змінити';

  @override
  String get todoTitle => 'Список справ';

  @override
  String get todoClearAll => 'очистити все';

  @override
  String get todoHint => 'Введи нову справу';

  @override
  String get calendarNoEvents => 'немає подій';

  @override
  String get alarmDialogTitle => 'Створити будильник';

  @override
  String get marsAppsAdd => '+ додати додаток';

  @override
  String get marsAppsAddTitle => 'Додати за назвою пакета';

  @override
  String marsAppsRemoveTitle(String name) {
    return 'Прибрати „$name“?';
  }

  @override
  String get remove => 'Прибрати';

  @override
  String get add => 'Додати';

  @override
  String get marsAppsInvalidPackage => 'Неправильна назва пакета.';

  @override
  String get marsAppsAlreadyListed => 'Уже є в списку.';

  @override
  String get marsAppsPlayStore => 'Google Play ↗';

  @override
  String get aboutStory1 =>
      'Кілька років тому я прочитав „Цифровий мінімалізм“ Кела Ньюпорта й замислився, як зробити користування смартфоном спокійнішим і усвідомленішим. Перейти на звичайний кнопковий телефон я не міг, але хотів такої ж простоти від свого смартфона. Тож створив лаунчер, якого мені бракувало.';

  @override
  String get aboutStory2 =>
      'Відтоді я користуюся ним щодня й потроху підлаштовую під своє життя. З часом він став швидким головним екраном без зайвого — з невеликими продуманими інструментами й керуванням жестами, яке не заважає. Метою було не додати більше можливостей, а зробити користування телефоном простішим.';

  @override
  String get aboutStory3 =>
      'Спочатку я робив цей інструмент лише для себе, а згодом захотів поділитися ним з іншими. Можливо, він допоможе й тобі користуватися телефоном трохи спокійніше й усвідомленіше. :)';

  @override
  String aboutWeatherAttribution(String source, String license) {
    return 'Дані про погоду надає $source ($license).';
  }

  @override
  String get aboutLicense => 'ліцензія';

  @override
  String get aboutMars =>
      'Mars — Minimalist And Really Simple. Родина невеликих, спокійних інструментів, яка поступово зростає. Їх об’єднує одна думка: добре розв’язувати одну проблему й ніколи не змагатися за твою увагу. Без реклами, без відстеження й без прийомів, що змушують повертатися знову й знову. Усе це створила одна людина, переконана, що інструменти мають служити тобі, а не маніпулювати тобою.';

  @override
  String get aboutMoreApps => 'Інші додатки Mars';

  @override
  String get aboutGetInTouch => 'Написати розробнику';

  @override
  String get aboutRate => 'Оцінити Mars Launcher';
}
