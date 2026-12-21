// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get settingsCheatSheet => 'Список жестов';

  @override
  String get settingsSetDefaultLauncher => 'Лаунчер по умолчанию';

  @override
  String get settingsSectionAppShortcuts => 'Ярлыки приложений';

  @override
  String get settingsAppNumber => 'Количество ярлыков';

  @override
  String get settingsSwipeLeft => 'Смахнуть влево';

  @override
  String get settingsSwipeRight => 'Смахнуть вправо';

  @override
  String get settingsClock => 'Часы';

  @override
  String get settingsWeather => 'Погода';

  @override
  String get settingsBattery => 'Батарея';

  @override
  String get settingsCalendar => 'Календарь';

  @override
  String get settingsSectionAppearance => 'Внешний вид';

  @override
  String get settingsFontSize => 'Размер шрифта';

  @override
  String get fontSizeSmall => 'S';

  @override
  String get fontSizeMedium => 'M';

  @override
  String get fontSizeLarge => 'L';

  @override
  String get settingsBackgroundColor => 'Цвет фона';

  @override
  String get settingsSearchColor => 'Цвет текста в поиске';

  @override
  String get settingsSectionOther => 'Другое';

  @override
  String get settingsKeyboardOnSearch => 'Клавиатура при поиске';

  @override
  String get settingsHiddenApps => 'Скрытые приложения';

  @override
  String get settingsMarsApps => 'Приложения Mars';

  @override
  String get settingsAbout => 'О приложении';

  @override
  String get notSet => 'Не выбрано';

  @override
  String get cancel => 'Отмена';

  @override
  String get done => 'Готово';

  @override
  String get reset => 'Сбросить';

  @override
  String get weatherDialogTitle => 'Включить погоду?';

  @override
  String get weatherDialogBody =>
      'Чтобы показывать текущую температуру, ваше местоположение анонимно передаётся в Open-Meteo.\n\nЭти данные используются только для обновления погоды — их не отслеживают и не продают.';

  @override
  String get weatherDialogEnable => 'Включить';

  @override
  String get weatherPermissionRequired =>
      'Для обновления погоды нужен доступ к местоположению';

  @override
  String get weatherPermissionOpenSettings =>
      'Нужен доступ к местоположению — открываем настройки';

  @override
  String get cheatSheetTitle => 'Список жестов';

  @override
  String get cheatSectionCore => 'Основные';

  @override
  String get cheatSectionNavigation => 'Навигация';

  @override
  String get cheatSectionWidgets => 'Виджеты';

  @override
  String get cheatTapApp => 'Нажать на приложение';

  @override
  String get cheatOpen => 'Открыть';

  @override
  String get cheatHoldApp => 'Удерживать приложение';

  @override
  String get cheatSetApp => 'Выбрать приложение';

  @override
  String get cheatHoldAnywhere => 'Удерживать пустое место';

  @override
  String get cheatDoubleTap => 'Дважды нажать';

  @override
  String get cheatToggleTheme => 'Сменить тему';

  @override
  String get cheatSwipeUp => 'Смахнуть вверх';

  @override
  String get cheatSearch => 'Поиск';

  @override
  String get cheatSwipeDown => 'Смахнуть вниз';

  @override
  String cheatQuickApp(int number) {
    return 'Быстрый запуск $number';
  }

  @override
  String get cheatTapWidget => 'Нажать на виджет';

  @override
  String get cheatOpenLinkedApp => 'Открыть приложение';

  @override
  String get cheatHoldClock => 'Удерживать часы';

  @override
  String get cheatAlarmMaker => 'Создать будильник';

  @override
  String get cheatHoldEvent => 'Удерживать событие';

  @override
  String get cheatTodoList => 'Список дел';

  @override
  String get cheatHoldTemp => 'Удерживать температуру';

  @override
  String get cheatSunUv => 'Восход/закат, UV';

  @override
  String get onboardingWelcomeTitle => 'Добро пожаловать в Mars';

  @override
  String get onboardingWelcomeBody => 'Здесь почти ничего нет. Так и задумано.';

  @override
  String get onboardingShortcutsTitle => 'Ваши ярлыки';

  @override
  String get onboardingShortcutsBody =>
      '[Удерживайте место], чтобы выбрать приложение. Нажмите, чтобы открыть.';

  @override
  String get onboardingSearchBody =>
      '[Смахните вверх], чтобы найти любое другое приложение.';

  @override
  String get onboardingSettingsBody =>
      '[Удерживайте пустое место], чтобы настроить Mars под себя.';

  @override
  String get onboardingRestTitle => 'Остальное — ваше';

  @override
  String get onboardingRestBody =>
      'Виджеты, темы, жесты. Изучайте их по ходу дела или загляните в [список жестов] в настройках.';

  @override
  String get onboardingSkip => 'Пропустить';

  @override
  String get onboardingBack => 'Назад';

  @override
  String get onboardingNext => 'Далее';

  @override
  String get appMenuRename => 'Переименовать';

  @override
  String get appMenuHide => 'Скрыть';

  @override
  String get appMenuInfo => 'О приложении';

  @override
  String get appMenuUninstall => 'Удалить';

  @override
  String toastRenamed(String oldName, String newName) {
    return '«$oldName» переименовано в «$newName».';
  }

  @override
  String toastNameReset(String name) {
    return 'Имя восстановлено: «$name»';
  }

  @override
  String toastAppHidden(String appName) {
    return 'Приложение «$appName» скрыто.';
  }

  @override
  String renameDialogTitle(String appName) {
    return 'Переименовать «$appName»';
  }

  @override
  String get renameHint => 'Введите новое имя';

  @override
  String get renameErrorEmpty => 'Имя не может быть пустым.';

  @override
  String get renameChange => 'Изменить';

  @override
  String get todoTitle => 'Список дел';

  @override
  String get todoClearAll => 'очистить всё';

  @override
  String get todoHint => 'Введите дело';

  @override
  String get calendarNoEvents => 'нет событий';

  @override
  String get alarmDialogTitle => 'Создать будильник';

  @override
  String get marsAppsAdd => '+ добавить';

  @override
  String get marsAppsAddTitle => 'Добавить по имени пакета';

  @override
  String marsAppsRemoveTitle(String name) {
    return 'Убрать «$name»?';
  }

  @override
  String get remove => 'Убрать';

  @override
  String get add => 'Добавить';

  @override
  String get marsAppsInvalidPackage => 'Недопустимое имя пакета.';

  @override
  String get marsAppsAlreadyListed => 'Уже в списке.';

  @override
  String get marsAppsPlayStore => 'Google Play ↗';

  @override
  String get aboutStory1 =>
      'Несколько лет назад я прочитал книгу Кэла Ньюпорта «Цифровой минимализм» и задумался о том, как сделать использование смартфона спокойнее и осознаннее. Я не мог перейти на кнопочный телефон, но хотел, чтобы смартфон был таким же простым, поэтому создал лаунчер, которого мне не хватало.';

  @override
  String get aboutStory2 =>
      'С тех пор я пользуюсь им каждый день, постепенно подстраивая его под свою жизнь. Со временем он стал быстрым и лаконичным главным экраном с небольшими продуманными инструментами и жестами, которые не мешают. Цель была не в том, чтобы добавить больше возможностей, а в том, чтобы пользоваться телефоном было проще.';

  @override
  String get aboutStory3 =>
      'Личный инструмент стал способом пользоваться телефоном, которым я захотел поделиться с другими. Возможно, с ним и ваш телефон станет немного спокойнее и пользоваться им будет осознаннее. :)';

  @override
  String aboutWeatherAttribution(String source, String license) {
    return 'Данные о погоде предоставлены $source ($license).';
  }

  @override
  String get aboutLicense => 'лицензия';

  @override
  String get aboutMars =>
      'Mars — Minimalist And Really Simple. Семейство небольших спокойных инструментов, объединённых одной идеей: хорошо решать одну задачу и никогда не бороться за ваше внимание. Никакой рекламы и слежки, ничего, что удерживало бы вас в приложении. Я создал их, потому что верю: инструменты должны служить вам, а не управлять вами.';

  @override
  String get aboutMoreApps => 'Другие приложения Mars';

  @override
  String get aboutGetInTouch => 'Связаться';

  @override
  String get aboutRate => 'Оценить Mars Launcher';
}
